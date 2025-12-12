import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_doc_scanner/flutter_doc_scanner.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ScanPage(),
    );
  }
}

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  dynamic _scanDocument;

  Future<void> scanFunction() async {
    try {
      final result = await FlutterDocScanner().getScanDocuments();

      if (!mounted) return;

      setState(() {
        _scanDocument = result ?? 'Unknown platform';
      });
    } catch (e) {
      setState(() {
        _scanDocument = 'Failed to scan document: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        title: const Text(
          "Scan Document",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: _scanDocument != null
            ? Text(_scanDocument.toString())
            : const Text("No document scanned yet"),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: scanFunction,
        label: const Text("Scan"),
      ),
    );
  }
}

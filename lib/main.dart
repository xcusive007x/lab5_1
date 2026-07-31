import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Responsive Grid Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const GridExamplePage(),
    );
  }
}

class GridExamplePage extends StatelessWidget {
  const GridExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    // สร้างข้อมูลจำลองสำหรับนำมาแสดงผลใน Grid
    final List<String> items = List.generate(
      20,
      (index) => 'Item ${index + 1}',
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Responsive GridView'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // โค้ดส่วน GridView.builder จากในภาพ
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200, // กำหนดความกว้างสูงสุดต่อช่อง
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1, // กำหนดสัดส่วนของช่อง (1 คือสี่เหลี่ยมจัตุรัส)
        ),
        itemBuilder: (context, i) => Card(
          elevation: 2,
          child: Center(
            child: Text(
              items[i],
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

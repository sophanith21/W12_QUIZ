import 'package:flutter/material.dart';
import 'package:w12_quiz/ui/groceries/grocery_form.dart';

import '../../models/grocery.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key, required this.groceryList});
  final List<Grocery> groceryList;

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  late List<Grocery> currentList;

  @override
  void initState() {
    super.initState();
    currentList = widget.groceryList;
  }

  void onCreate() async {
    // TODO-4 - Navigate to the form screen using the Navigator push
    Grocery? newItem = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NewItem()),
    );
    if (newItem != null) {
      setState(() {
        currentList.add(newItem);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));

    if (currentList.isNotEmpty) {
      //  Display groceries with an Item builder and  LIst Tile
      content = ListView.builder(
        itemCount: currentList.length,
        itemBuilder: (context, index) =>
            GroceryItem(grocery: currentList[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [IconButton(onPressed: onCreate, icon: const Icon(Icons.add))],
      ),
      body: content,
    );
  }
}

class GroceryItem extends StatelessWidget {
  const GroceryItem({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(color: grocery.category.color, width: 15, height: 15),
      title: Text(grocery.name),
      trailing: Text(grocery.quantity.toString()),
    );
  }
}

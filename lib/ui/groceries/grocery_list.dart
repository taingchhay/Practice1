import 'package:flutter/material.dart';
import 'package:practice_1/ui/groceries/grocery_form.dart';

import '../../data/mock_grocery_repository.dart';
import '../../models/grocery.dart';

class GroceryList extends StatefulWidget {
  const GroceryList({super.key});

  @override
  State<GroceryList> createState() => _GroceryListState();
}

class _GroceryListState extends State<GroceryList> {
  List<Grocery> _groceryItems = List.from(dummyGroceryItems);
  void onCreate() {
    // TODO-4 - Navigate to the form screen using the Navigator push
  }

  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));
    
    if (_groceryItems.isNotEmpty) {
      //  Display groceries with an Item builder and  LIst Tile
      content = ListView.builder(
        itemCount: _groceryItems.length,
        itemBuilder: (context, index) =>
            GroceryItem(grocery: _groceryItems[index]),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Groceries'),
        actions: [
          IconButton(
            onPressed: () async {
              final newGrocery = await Navigator.push<Grocery>(
                context,
                MaterialPageRoute(builder: (context) => NewItem()),
              );
              if (newGrocery != null) {
                setState(() {
                  _groceryItems.add(newGrocery);
                });
              }
            },
            icon: const Icon(Icons.add),
          ),
        ],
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

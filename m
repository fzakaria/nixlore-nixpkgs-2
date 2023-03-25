From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] Add lib.fileset.optional
Date: Sat, 25 Mar 2023 01:13:52 +0000
Message-ID: <222981.patch.ab93250e214f@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/ab93250e214f5647a26ebe0ccb685da35c1894b5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 63 ++++++++++++++++++++++++++++++++-----------------
 1 file changed, 42 insertions(+), 21 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index b835faafade1..1ecb3dbfb0a2 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -124,6 +124,31 @@ let
     '';
   };
 
+  # Create a file set from a path
+  # Type: Path -> <fileset>
+  _singleton = path:
+    let
+      type = pathType path;
+    in
+    if type == "directory" then
+      _create path type
+    else
+      # Always coerce to a directory
+      # If we don't do this we run into problems like:
+      # - What should `importToStore { base = ./default.nix; entryPoint = ./default.nix; fileset = difference ./default.nix ./default.nix; }` do?
+      #   - Importing an empty directory wouldn't make much sense because our `base` is a file
+      #   - Neither can we create a store path containing nothing at all
+      #   - The only option is to throw an error that `base` should be a directory
+      # - Should `filter (file: file.name == "default.nix") ./default.nix` run the predicate on the ./default.nix file?
+      #   - If no, should the result include or exclude ./default.nix? In any case, it would be confusing and inconsistent
+      #   - If yes, it needs to consider ./. to have influence the filesystem result, so filter would change the necessary base
+      _create (dirOf path)
+        (_nestTree
+          (dirOf path)
+          [ (baseNameOf path) ]
+          type
+        );
+
   # Coerce a value to a fileset
   # Type: String -> String -> Any -> <fileset>
   _coerce = function: context: value:
@@ -134,27 +159,7 @@ let
     else if ! pathExists value then
       throw "lib.fileset.${function}: Expected ${context} \"${toString value}\" to be a path that exists, but it doesn't."
     else
-      let
-        type = pathType value;
-      in
-      if type == "directory" then
-        _create value type
-      else
-        # Always coerce to a directory
-        # If we don't do this we run into problems like:
-        # - What should `importToStore { base = ./default.nix; entryPoint = ./default.nix; fileset = difference ./default.nix ./default.nix; }` do?
-        #   - Importing an empty directory wouldn't make much sense because our `base` is a file
-        #   - Neither can we create a store path containing nothing at all
-        #   - The only option is to throw an error that `base` should be a directory
-        # - Should `filter (file: file.name == "default.nix") ./default.nix` run the predicate on the ./default.nix file?
-        #   - If no, should the result include or exclude ./default.nix? In any case, it would be confusing and inconsistent
-        #   - If yes, it needs to consider ./. to have influence the filesystem result, so filter would change the necessary base
-        _create (dirOf value)
-          (_nestTree
-            (dirOf value)
-            [ (baseNameOf value) ]
-            type
-          );
+      _singleton value;
 
   # Nest a tree under some further components
   # Type: Path -> [ String ] -> <tree> -> <tree>
@@ -538,6 +543,22 @@ in {
   */
   coerce = value: _coerce "coerce" "argument" value;
 
+  /*
+  Create a file set containing all files contained in a path (see `coerce`), or no files if the path doesn't exist.
+
+  This is useful when you want to include a file only if it actually exists.
+
+  Type:
+    optional :: Path -> FileSet
+  */
+  optional = path:
+    if ! isPath path then
+      throw "lib.fileset.optional: Expected argument to be a path, but got a ${typeOf path}."
+    else if pathExists path then
+      _singleton path
+    else
+      _create path null;
+
   /*
   Incrementally evaluate and trace a file set in a pretty way.
   Functionally this is the same as splitting the result from `lib.fileset.pretty` into lines and tracing those.

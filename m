From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/27] filter -> fileFilter, directoryMatches -> directoryFilter
Date: Sat, 25 Mar 2023 01:13:55 +0000
Message-ID: <222981.patch.ca9d82f74139@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/ca9d82f74139a013a1580580e7e082a7007da36f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/fileset.section.md |  4 ++--
 lib/fileset.nix                  | 28 ++++++++++++++--------------
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
index d2c9e45be00e..96815f032d46 100644
--- a/doc/functions/fileset.section.md
+++ b/doc/functions/fileset.section.md
@@ -91,10 +91,10 @@ difference
 - src (recursive directory)
 ```
 
-Another important function is [`filter`](#function-library-lib.fileset.filter), which filters out files based on a predicate function:
+Another important function is [`fileFilter`](#function-library-lib.fileset.fileFilter), which filters out files based on a predicate function:
 ```nix
 # Filter for C files contained in ./.
-filter
+fileFilter
   (file: file.ext == "c")
   ./.
 ```
diff --git a/lib/fileset.nix b/lib/fileset.nix
index e3e6e1e596ac..82f4bc102041 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -140,7 +140,7 @@ let
       #   - Importing an empty directory wouldn't make much sense because our `base` is a file
       #   - Neither can we create a store path containing nothing at all
       #   - The only option is to throw an error that `base` should be a directory
-      # - Should `filter (file: file.name == "default.nix") ./default.nix` run the predicate on the ./default.nix file?
+      # - Should `fileFilter (file: file.name == "default.nix") ./default.nix` run the predicate on the ./default.nix file?
       #   - If no, should the result include or exclude ./default.nix? In any case, it would be confusing and inconsistent
       #   - If yes, it needs to consider ./. to have influence the filesystem result, so filter would change the necessary base
       _create (dirOf path)
@@ -837,7 +837,7 @@ in {
   - Potentially other attributes in the future
 
   Type:
-    filter ::
+    fileFilter ::
       ({
         name :: String,
         type :: String,
@@ -847,9 +847,9 @@ in {
       -> FileSet
       -> FileSet
   */
-  filter = predicate: maybeFileset:
+  fileFilter = predicate: maybeFileset:
     let
-      fileset = _coerce "filter" "second argument" maybeFileset;
+      fileset = _coerce "fileFilter" "second argument" maybeFileset;
       recurse = focusPath: tree:
         mapAttrs (name: subtree:
           if isAttrs subtree || subtree == "directory" then
@@ -861,7 +861,7 @@ in {
               ext = mapNullable head (match ".*\\.(.*)" name);
               # To ensure forwards compatibility with more arguments being added in the future,
               # adding an attribute which can't be deconstructed :)
-              "This attribute is passed to prevent fileFilter predicate functions from breaking when more attributes are added in the future. Please add `...` to the function to handle this and further arguments." = null;
+              "This attribute is passed to prevent `lib.fileset.fileFilter` predicate functions from breaking when more attributes are added in the future. Please add `...` to the function to handle this and future additional arguments." = null;
             }
           then
             subtree
@@ -875,19 +875,19 @@ in {
   A file set containing all files that are contained in a directory whose name satisfies the given predicate.
   Only directories under the given path are checked, this is to ensure that components outside of the given path cannot influence the result.
   Consequently this function does not accept a file set as an argument.
-  If you need to filter files in a file set based on components, use `intersect myFileSet (directoryMatches myPredicate myPath)` instead.
+  If you need to filter files in a file set based on components, use `intersect myFileSet (directoryFilter myPredicate myPath)` instead.
 
   Type:
-    directoryMatches :: (String -> Bool) -> Path -> FileSet
+    directoryFilter :: (String -> Bool) -> Path -> FileSet
 
   Example:
     # Select all files in hidden directories within ./.
-    directoryMatches (hasPrefix ".") ./.
+    directoryFilter (hasPrefix ".") ./.
 
     # Select all files in directories named `build` within ./src
-    directoryMatches (name: name == "build") ./src
+    directoryFilter (name: name == "build") ./src
   */
-  directoryMatches = predicate: path:
+  directoryFilter = predicate: path:
     let
       recurse = focusPath:
         mapAttrs (name: type:
@@ -902,12 +902,12 @@ in {
     in
     if path._type or null == "fileset" then
       throw ''
-        lib.fileset.directoryMatches: Expected second argument to be a path, but it's a file set.
-            If you need to filter files in a file set, use `intersect myFileSet (directoryMatches myPredicate myPath)` instead.''
+        lib.fileset.directoryFilter: Expected second argument to be a path, but it's a file set.
+            If you need to filter files in a file set, use `intersect myFileSet (directoryFilter myPredicate myPath)` instead.''
     else if ! isPath path then
-      throw "lib.fileset.directoryMatches: Expected second argument to be a path, but got a ${typeOf path}."
+      throw "lib.fileset.directoryFilter: Expected second argument to be a path, but got a ${typeOf path}."
     else if pathType path != "directory" then
-      throw "lib.fileset.directoryMatches: Expected second argument \"${toString path}\" to be a directory, but it's not."
+      throw "lib.fileset.directoryFilter: Expected second argument \"${toString path}\" to be a directory, but it's not."
     else
       _create path (recurse path);
 

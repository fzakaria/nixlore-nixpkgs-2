From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] importToStore -> addToStore
Date: Sat, 25 Mar 2023 01:13:58 +0000
Message-ID: <222981.patch.884ace1a3293@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/884ace1a3293d5213b2241ee043a66887f66723f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/fileset.section.md | 12 ++++++------
 lib/fileset.nix                  | 24 ++++++++++++------------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/doc/functions/fileset.section.md b/doc/functions/fileset.section.md
index 96815f032d46..626ac815b3c3 100644
--- a/doc/functions/fileset.section.md
+++ b/doc/functions/fileset.section.md
@@ -3,7 +3,7 @@
 The [`lib.fileset`](#sec-functions-library-fileset) functions allow you to work with _file sets_.
 File sets efficiently represent a set of local files.
 They can easily be created and combined for complex behavior.
-Their files can also be imported into the store and used as a derivation source.
+Their files can also be added to the Nix store and used as a derivation source.
 
 The best way to experiment with file sets is to start a `nix repl` and load the file set functions:
 ```
@@ -104,9 +104,9 @@ fileFilter
   - main.c (regular)
 ```
 
-File sets can be imported into the store using the [`importToStore`](#function-library-lib.fileset.importToStore) function. This function requires the `entryPoint` argument to indicate where the resulting string (via `outPath`, see [`toString`](https://nixos.org/manual/nix/stable/language/builtins.html?highlight=outPath#builtins-toString)) should be focused on, meaning that when you `cd ${importToStore ...}`, the files will be available at paths relative to `entryPoint`:
+File sets can be added to the Nix store using the [`addToStore`](#function-library-lib.fileset.addToStore) function. This function requires the `entryPoint` argument to indicate where the resulting string (via `outPath`, see [`toString`](https://nixos.org/manual/nix/stable/language/builtins.html?highlight=outPath#builtins-toString)) should be focused on, meaning that when you `cd ${addToStore ...}`, the files will be available at paths relative to `entryPoint`:
 ```nix
-nix-repl> importToStore {
+nix-repl> addToStore {
             entryPoint = ./.;
             fileset = union ./Makefile ./src;
           }
@@ -129,7 +129,7 @@ $ find .
 Sometimes we also want to make files outside of the `entryPoint` accessible. This can be done using the optional `base` argument:
 
 ```nix
-nix-repl> importToStore {
+nix-repl> addToStore {
             base = ../.;
             entryPoint = ./.;
             fileset = unions [
@@ -163,7 +163,7 @@ As you can see, when changing to the `outPath` directory, we can still find the
 Note however that the directory name `project` is included in the store path, meaning that the hashes will change when you rename that directory.
 Therefore `base` should not be set higher up than the current version control root directory, otherwise the result can change even when no files in the directory changed.
 
-Lastly, here's an example of how we can define derivation sources using file sets using [`importToStore`](#function-library-lib.fileset.importToStore):
+Lastly, here's an example of how we can define derivation sources using file sets using [`addToStore`](#function-library-lib.fileset.addToStore):
 ```nix
 # default.nix
 with import <nixpkgs> {};
@@ -177,7 +177,7 @@ in
 fs.trace {} sourceFiles
 stdenv.mkDerivation {
   name = "my-project";
-  src = fs.importToStore {
+  src = fs.addToStore {
     entryPoint = ./.;
     fileset = sourceFiles;
   };
diff --git a/lib/fileset.nix b/lib/fileset.nix
index 07ae65c8d962..9567868ad62d 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -137,7 +137,7 @@ let
     else
       # Always coerce to a directory
       # If we don't do this we run into problems like:
-      # - What should `importToStore { base = ./default.nix; entryPoint = ./default.nix; fileset = difference ./default.nix ./default.nix; }` do?
+      # - What should `addToStore { base = ./default.nix; entryPoint = ./default.nix; fileset = difference ./default.nix ./default.nix; }` do?
       #   - Importing an empty directory wouldn't make much sense because our `base` is a file
       #   - Neither can we create a store path containing nothing at all
       #   - The only option is to throw an error that `base` should be a directory
@@ -482,7 +482,7 @@ in {
   If you need to ensure such directories exist in the result, consider creating and including a hidden file.
 
   Type:
-    importToStore :: {
+    addToStore :: {
       (optional) base :: Path,
       entryPoint :: Path,
       fileset :: FileSet,
@@ -492,9 +492,9 @@ in {
       _subpath :: String,
     }
   */
-  importToStore = { name ? "source", base ? entryPoint, entryPoint, fileset }@args:
+  addToStore = { name ? "source", base ? entryPoint, entryPoint, fileset }@args:
     let
-      actualFileset = _coerce "importToStore" "attribute `fileset`" fileset;
+      actualFileset = _coerce "addToStore" "attribute `fileset`" fileset;
 
       # Directories that recursively have no files in them will always be `null`
       sparseTree =
@@ -515,7 +515,7 @@ in {
             else
               tree;
           resultingTree = recurse actualFileset._base actualFileset._tree;
-          # The fileset's _base might be below the base of the `importToStore`, so we need to lift the tree up to `base`
+          # The fileset's _base might be below the base of the `addToStore`, so we need to lift the tree up to `base`
           extraBaseNesting = removePrefix base actualFileset._base;
         in _nestTree base extraBaseNesting resultingTree;
 
@@ -538,33 +538,33 @@ in {
         if ! isPath value then
           if value._isLibCleanSourceWith or false then
             throw ''
-              lib.fileset.importToStore: Expected attribute `${name}` to be a path, but it's a value produced by `lib.sources` instead.
+              lib.fileset.addToStore: Expected attribute `${name}` to be a path, but it's a value produced by `lib.sources` instead.
                   Such a value is only supported when converted to a file set using `lib.fileset.impureFromSource` and passed to the `fileset` attribute, where it may also be combined using other functions from `lib.fileset`.''
           else if isCoercibleToString value then
             throw ''
-              lib.fileset.importToStore: Expected attribute `${name}` to be a path, but it's a string-like value instead, possibly a Nix store path.
+              lib.fileset.addToStore: Expected attribute `${name}` to be a path, but it's a string-like value instead, possibly a Nix store path.
                   Such a value is not supported, `lib.fileset` only supports local file filtering.''
           else
-            throw "lib.fileset.importToStore: Expected attribute `${name}` to be a path, but it's a ${typeOf value} instead."
+            throw "lib.fileset.addToStore: Expected attribute `${name}` to be a path, but it's a ${typeOf value} instead."
         else if pathType value != "directory" then
           # This would also be caught by the `may be influenced` condition further down, because of how files always set their containing directories as the base
           # We can catch this earlier here for a better error message
-          throw "lib.fileset.importToStore: The `${name}` attribute \"${toString value}\" is expected to be a path pointing to a directory, but it's pointing to a file instead."
+          throw "lib.fileset.addToStore: The `${name}` attribute \"${toString value}\" is expected to be a path pointing to a directory, but it's pointing to a file instead."
         else true;
 
     in
     assert assertPath "entryPoint" entryPoint;
     assert assertPath "base" base;
     if ! hasPrefix base entryPoint then
-      throw "lib.fileset.importToStore: The `entryPoint` attribute \"${toString entryPoint}\" is expected to be under the `base` attribute \"${toString base}\", but it's not."
+      throw "lib.fileset.addToStore: The `entryPoint` attribute \"${toString entryPoint}\" is expected to be under the `base` attribute \"${toString base}\", but it's not."
     else if ! hasPrefix base actualFileset._base then
       throw ''
-        lib.fileset.importToStore: The file set may be influenced by files in "${toString actualFileset._base}", which is outside of the `base` attribute${optionalString (! args ? base) ", implicitly set to the same as the `entryPoint` attribute,"} "${toString base}". To resolve this:
+        lib.fileset.addToStore: The file set may be influenced by files in "${toString actualFileset._base}", which is outside of the `base` attribute${optionalString (! args ? base) ", implicitly set to the same as the `entryPoint` attribute,"} "${toString base}". To resolve this:
             - If "${toString actualFileset._base}" is inside your project directory, set the `base` attribute to the same value.
             - If "${toString actualFileset._base}" is outside your project directory and you do not want it to be able to influence the contents of the file set, make sure to not use file set operations on such a directory.''
     else if ! inSet (deconstruct entryPoint).components then
       # This likely indicates a mistake, catching this here also ensures we don't have to handle this special case of a potential empty directory
-      throw "lib.fileset.importToStore: The file set contains no files under the `entryPoint` attribute \"${toString entryPoint}\"."
+      throw "lib.fileset.addToStore: The file set contains no files under the `entryPoint` attribute \"${toString entryPoint}\"."
     else
     let
       # We're not using `lib.sources`, because sources with `_subpath` and `_root` can't be composed properly with those functions

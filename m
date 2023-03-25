From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] lib.fileset.{impureFromSource -> fromSource}
Date: Sat, 25 Mar 2023 01:14:05 +0000
Message-ID: <222981.patch.5c2a1c794299@nixpkgs.nixlore.dev>
In-Reply-To: <222981@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981/commits/5c2a1c794299bb64121c774e2a9b8d20f70f6122
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fileset.nix | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/lib/fileset.nix b/lib/fileset.nix
index 26a9deda4a0e..61c6f0821de3 100644
--- a/lib/fileset.nix
+++ b/lib/fileset.nix
@@ -186,7 +186,7 @@ let
       if value._isLibCleanSourceWith or false then
         throw ''
           lib.fileset.${function}: Expected ${context} to be a path, but it's a value produced by `lib.sources` instead.
-              Such a value is only supported when converted to a file set using `lib.fileset.impureFromSource`.''
+              Such a value is only supported when converted to a file set using `lib.fileset.fromSource`.''
       else if isCoercibleToString value then
         throw ''
           lib.fileset.${function}: Expected ${context} to be a path, but it's a string-coercible value instead, possibly a Nix store path.
@@ -586,6 +586,24 @@ in {
           "${root}/${concatStringsSep "/" components}";
     };
 
+  /*
+  Create a file set from a filtered local source as produced by the `lib.sources` functions.
+  This does not import anything into the store.
+
+  Type:
+    fromSource :: SourceLike -> FileSet
+
+  Example:
+    fromSource (lib.sources.cleanSource ./.)
+  */
+  fromSource = source:
+    if ! source._isLibCleanSourceWith or false || ! source ? origSrc || ! source ? filter then
+      throw "lib.fileset.fromSource: Expected the argument to be a value produced from `lib.sources`, but got a ${typeOf source} instead."
+    else if ! isPath source.origSrc then
+      throw "lib.fileset.fromSource: Expected the argument to be source-like value of a local path."
+    else
+      _fromSource source.origSrc source.filter;
+
   /*
   Coerce a value to a file set:
 
@@ -602,22 +620,6 @@ in {
   */
   coerce = value: _coerce "coerce" "argument" value;
 
-  /*
-  Create a file set from a filtered source as produced by the `lib.sources` functions.
-
-  This function may be impure because the `lib.sources`-based file filters have access to the absolute file paths, which can be altered without changing any files in the project.
-
-  Type:
-    impureFromSource :: SourceLike -> FileSet
-
-  Example:
-    impureFromSource (lib.sources.cleanSource ./.)
-  */
-  impureFromSource = source:
-    if ! source._isLibCleanSourceWith or false || ! source ? origSrc || ! source ? filter then
-      throw "lib.fileset.impureFromSource: Expected the argument to be a value produced from `lib.sources`, but got a ${typeOf source} instead."
-    else
-      _fromSource source.origSrc source.filter;
 
   /*
   Create a file set containing all files contained in a path (see `coerce`), or no files if the path doesn't exist.

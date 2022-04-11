From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/generators: rework recursion limit tracking
Date: Mon, 11 Apr 2022 21:02:30 +0000
Message-ID: <168327.patch.e4d7dc4ecf83@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327/commits/e4d7dc4ecf839c4af2d51ba096b3b8f555d4160a
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids weird issues when recursing into magic attributes
like __functor and __pretty by counting recursions only
when actually necessary.
---
 lib/generators.nix | 39 +++++++++++++++++++++++++++++++++------
 lib/options.nix    |  4 +---
 lib/tests/misc.nix | 22 ++++++++++------------
 3 files changed, 44 insertions(+), 21 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 3bc0fee332ae..2a55f3c520c7 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -267,6 +267,29 @@ rec {
       in
         mapAny 0;
 
+  /*
+   * Wrap a function enforcing a maximum recursion depth limit.
+   * The function needs to take { recurse, depth, value } as
+   * arguments, and call `recurse nextValue` to recurse
+   * and increment the depth counter properly.
+   *
+   * Mostly useful for limited-depth serializers.
+   */
+  withRecursionLimit = maxDepth: fn:
+    let
+      wrapper = { value, depth }: fn {
+        recurse = value:
+        let
+          newDepth = depth + 1;
+        in
+          if maxDepth == null || newDepth < maxDepth then
+            wrapper { inherit value; depth = newDepth; }
+          else "<...>";
+        inherit value depth;
+      };
+    in
+      v: wrapper { value = v; depth = 0; };
+
   /* Pretty print a value, akin to `builtins.trace`.
     * Should probably be a builtin as well.
     */
@@ -276,11 +299,15 @@ rec {
        (This means fn is type Val -> String.) */
     allowPrettyValues ? false,
     /* If this option is true, the output is indented with newlines for attribute sets and lists */
-    multiline ? true
+    multiline ? true,
+    /* Maximum recursion depth to evaluate things */
+    maxDepth ? null
   }@args:
     let
-    go = indent: v: with builtins;
-    let     isPath   = v: typeOf v == "path";
+    go = { recurse, value, depth }: with builtins;
+    let     v          = value;
+            indent     = libStr.repeat depth "  ";
+            isPath     = v: typeOf v == "path";
             introSpace = if multiline then "\n${indent}  " else " ";
             outroSpace = if multiline then "\n${indent}" else " ";
     in if   isInt      v then toString v
@@ -305,7 +332,7 @@ rec {
     else if isList     v then
       if v == [] then "[ ]"
       else "[" + introSpace
-        + libStr.concatMapStringsSep introSpace (go (indent + "  ")) v
+        + libStr.concatMapStringsSep introSpace recurse v
         + outroSpace + "]"
     else if isFunction v then
       let fna = lib.functionArgs v;
@@ -324,10 +351,10 @@ rec {
       else "{" + introSpace
           + libStr.concatStringsSep introSpace (libAttr.mapAttrsToList
               (name: value:
-                "${libStr.escapeNixIdentifier name} = ${go (indent + "  ") value};") v)
+                "${libStr.escapeNixIdentifier name} = ${recurse value};") v)
         + outroSpace + "}"
     else abort "generators.toPretty: should never happen (v = ${v})";
-  in go "";
+  in withRecursionLimit maxDepth go;
 
   # PLIST handling
   toPlist = {}: v: let
diff --git a/lib/options.nix b/lib/options.nix
index 4aa9fe6e78c5..a1422acea4f8 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -309,9 +309,7 @@ rec {
   showDefs = defs: concatMapStrings (def:
     let
       # Pretty print the value for display, if successful
-      prettyEval = builtins.tryEval
-        (lib.generators.toPretty { }
-          (lib.generators.withRecursion { depthLimit = 10; throwOnDepthLimit = false; } def.value));
+      prettyEval = builtins.tryEval (lib.generators.toPretty { maxDepth = 5; } def.value);
       # Split it into its lines
       lines = filter (v: ! isList v) (builtins.split "\n" prettyEval.value);
       # Only display the first 5 lines, and indent them for better visibility
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d4218b222a97..08f16d5bf0b8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -614,18 +614,16 @@ runTests {
       a.b = 1;
       a.c = a;
     in {
-      expr = generators.toPretty { } (generators.withRecursion { throwOnDepthLimit = false; depthLimit = 2; } a);
-      expected = "{\n  b = 1;\n  c = {\n    b = \"<unevaluated>\";\n    c = {\n      b = \"<unevaluated>\";\n      c = \"<unevaluated>\";\n    };\n  };\n}";
-    };
-
-  testToPrettyLimitThrow =
-    let
-      a.b = 1;
-      a.c = a;
-    in {
-      expr = (builtins.tryEval
-        (generators.toPretty { } (generators.withRecursion { depthLimit = 2; } a))).success;
-      expected = false;
+      expr = generators.toPretty { maxDepth = 2; } a;
+      expected = ''
+        {
+          b = 1;
+          c = {
+            b = <...>;
+            c = <...>;
+          };
+        }'';
+        # ^ important: toPretty does not include a trailing newline
     };
 
   testToPrettyMultiline = {

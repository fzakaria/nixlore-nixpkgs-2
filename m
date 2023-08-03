From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib/types: fix laziness 3
Date: Thu, 03 Aug 2023 09:41:55 +0000
Message-ID: <246939.patch.ae5d48dbb101@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/ae5d48dbb1010a5c08e790075bf7cf40ebd72591
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh           |  8 +++---
 lib/tests/modules/enumWith.nix |  3 ++-
 lib/types.nix                  | 45 +++++++++++++++++-----------------
 3 files changed, 28 insertions(+), 28 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 4e457ec842f1..472cc1608d49 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -445,7 +445,7 @@ checkConfigOutput '^42$' config.enumInt ./enum.nix
 checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enum.nix
 checkConfigOutput '^42$' config.merge ./enum.nix
 checkConfigOutput '^42$' config.priorities ./enum.nix
-checkConfigError 'enum: `values` is not a list' config.string ./enum.nix
+checkConfigError 'enum: `values'\''` is not a list' config.string ./enum.nix
 
 # types.enumWith
 checkConfigOutput '^"f"$' config.enumString ./enumWith.nix
@@ -453,9 +453,9 @@ checkConfigOutput '^24$' config.enumInt ./enumWith.nix
 checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enumWith.nix
 checkConfigOutput '^24$' config.merge ./enumWith.nix
 checkConfigOutput '^24$' config.priorities ./enumWith.nix
-checkConfigError 'enumAttrs: `attrs` must be an attribute set' config.stringAttrs ./enumWith.nix
-checkConfigError 'enumWith: `keyValues` is not a list' config.string ./enumWith.nix
-checkConfigError 'enumWith: Some attrset in list `keyValues` is missing `key` or `value` attribute' config.missing ./enumWith.nix
+checkConfigError 'enumAttrs: `attrs'\''` is not an attribute set' config.stringAttrs ./enumWith.nix
+checkConfigError 'enumWith: `keyValues'\''` is not a list' config.string ./enumWith.nix
+checkConfigError 'enumWith: Some attrset in list `keyValues'\''` is missing `key` or `value` attribute' config.missing ./enumWith.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/enumWith.nix b/lib/tests/modules/enumWith.nix
index c1a4d7ec7d36..2187485391c2 100644
--- a/lib/tests/modules/enumWith.nix
+++ b/lib/tests/modules/enumWith.nix
@@ -1,10 +1,11 @@
 { lib, ... }:
 with lib;
+with attrsets;
 with types;
 {
   options = mapAttrs (_: type: mkOption { inherit type; }) rec {
     enumString = enumAttrs { "foo" = "f"; };
-    enumInt = enumWith [ (attrsets.keyValuePair 42 24) ];
+    enumInt = enumWith [ (keyValuePair 42 24) ];
     merge = enumString.typeMerge enumInt.functor;
     multiple = merge;
     priorities = merge;
diff --git a/lib/types.nix b/lib/types.nix
index b4657bdb2b08..629a71070f58 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -827,33 +827,37 @@ rec {
       };
 
     # A value from a set of allowed ones.
-    enum = values:
+    enum = values':
       let
-        type = enumWith (map (v: keyValuePair v v) values);
+        values =
+          assert lib.assertMsg (isList values')
+            "enum: `values'` is not a list: ${builtins.typeOf values'}: ${toPretty {} values'}";
+          values';
       in
-      type // {
-        check =
-          assert lib.assertMsg (isList values)
-            "enum: `values` is not a list: ${builtins.typeOf values}: ${toPretty {} values}";
-          type.check;
-      };
+      enumWith (map (v: keyValuePair v v) values);
 
     # A type that accepts the attribute names of `attrs`,
     # and returns an option value that corresponds to the attribute value
-    enumAttrs = attrs:
+    enumAttrs = attrs':
       let
-        type = enumWith (mapAttrsToList keyValuePair attrs);
+        attrs =
+          assert lib.assertMsg (isAttrs attrs')
+            "enumAttrs: `attrs'` is not an attribute set: ${builtins.typeOf attrs'}: ${toPretty {} attrs'}";
+          attrs';
       in
-      type // {
-        check =
-          assert lib.assertMsg (isAttrs attrs)
-            "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
-          type.check;
-      };
+      enumWith (mapAttrsToList keyValuePair attrs);
 
     # A type that accepts the attribute `key` of attribute sets in list `keyValues`,
     # and returns an option value that corresponds to the attribute `value`,
-    enumWith = keyValues:
+    enumWith = keyValues':
+      let
+        keyValues =
+          assert lib.assertMsg (isList keyValues')
+            "enumWith: `keyValues'` is not a list: ${builtins.typeOf keyValues'}: ${toPretty {} keyValues'}";
+          assert lib.assertMsg (all (v: v ? key && v ? value) keyValues')
+            "enumWith: Some attrset in list `keyValues'` is missing `key` or `value` attribute: ${toPretty {} keyValues'}";
+          keyValues';
+      in
       mkOptionType rec {
         name = "enumWith";
         description =
@@ -882,12 +886,7 @@ rec {
           if length keyValues < 2
           then "noun"
           else "conjunction";
-        check =
-          assert lib.assertMsg (isList keyValues)
-            "enumWith: `keyValues` is not a list: ${builtins.typeOf keyValues}: ${toPretty {} keyValues}";
-          assert lib.assertMsg (all (v: v ? key && v ? value) keyValues)
-            "enumWith: Some attrset in list `keyValues` is missing `key` or `value` attribute: ${toPretty {} keyValues}";
-          flip elem (catAttrs "key" keyValues);
+        check = flip elem (catAttrs "key" keyValues);
         merge = loc: defs:
           (findFirst (v: v.key == (mergeEqualOption loc defs)) {} keyValues).value;
         functor = (defaultFunctor name) // { type = enumWith; payload = keyValues; binOp = concat; };

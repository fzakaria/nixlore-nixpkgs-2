From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib/types: enable asserts, rename argument, simplify functor
Date: Thu, 03 Aug 2023 09:41:53 +0000
Message-ID: <246939.patch.d82aa84066b4@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/d82aa84066b4760cce52cf9c8ed68b1346f38f2c
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix                              | 15 ++++
 lib/tests/modules.sh                          | 17 ++--
 lib/tests/modules/enum.nix                    | 10 +--
 lib/tests/modules/enumWith.nix                | 18 ++---
 lib/types.nix                                 | 79 +++++++++----------
 .../development/option-types.section.md       | 17 ++--
 6 files changed, 82 insertions(+), 74 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 77e36d3271f7..0c40faf560a1 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -487,6 +487,21 @@ rec {
     value:
     { inherit name value; };
 
+  /* Utility function that creates a `{key, value}` pair.
+
+     Example:
+       keyValuePair 6 "some"
+       => { key = 6; value = "some"; }
+
+     Type:
+       keyValuePair :: Any -> Any -> { key :: Any; value :: Any; }
+  */
+  keyValuePair =
+    # Attribute `key`
+    key:
+    # Attribute `value`
+    value:
+    { inherit key value; };
 
   /* Apply a function to each element in an attribute set, creating a new attribute set.
 
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 18af2312d587..4e457ec842f1 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -440,23 +440,22 @@ checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 
 # types.enum
-checkConfigOutput '^"foo"$' config.enum_string ./enum.nix
-checkConfigOutput '^42$' config.enum_int ./enum.nix
+checkConfigOutput '^"foo"$' config.enumString ./enum.nix
+checkConfigOutput '^42$' config.enumInt ./enum.nix
 checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enum.nix
 checkConfigOutput '^42$' config.merge ./enum.nix
 checkConfigOutput '^42$' config.priorities ./enum.nix
-checkConfigError 'enum: `values` must be a list' config.string ./enum.nix
+checkConfigError 'enum: `values` is not a list' config.string ./enum.nix
 
 # types.enumWith
-checkConfigOutput '^"f"$' config.enum_string ./enumWith.nix
-checkConfigOutput '^24$' config.enum_int ./enumWith.nix
+checkConfigOutput '^"f"$' config.enumString ./enumWith.nix
+checkConfigOutput '^24$' config.enumInt ./enumWith.nix
 checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enumWith.nix
 checkConfigOutput '^24$' config.merge ./enumWith.nix
 checkConfigOutput '^24$' config.priorities ./enumWith.nix
-checkConfigError 'enumAttrs: `attrs` must be an attribute set' config.string_attrs ./enumWith.nix
-checkConfigError 'enumWith: Mapping must be a list' config.string ./enumWith.nix
-checkConfigError 'enumWith: Some of the mappings missing `name` or `value` attribute' config.missing ./enumWith.nix
-checkConfigError 'enumWith: Some of the mappings are duplicated' config.duplicate ./enumWith.nix
+checkConfigError 'enumAttrs: `attrs` must be an attribute set' config.stringAttrs ./enumWith.nix
+checkConfigError 'enumWith: `keyValues` is not a list' config.string ./enumWith.nix
+checkConfigError 'enumWith: Some attrset in list `keyValues` is missing `key` or `value` attribute' config.missing ./enumWith.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/enum.nix b/lib/tests/modules/enum.nix
index 6e6681ab2014..5b0079959afc 100644
--- a/lib/tests/modules/enum.nix
+++ b/lib/tests/modules/enum.nix
@@ -3,17 +3,17 @@ with lib;
 with types;
 {
   options = mapAttrs (_: type: mkOption { inherit type; }) rec {
-    enum_string = enum [ "foo" ];
-    enum_int = enum [ 42 ];
-    merge = enum_string.typeMerge enum_int.functor;
+    enumString = enum [ "foo" ];
+    enumInt = enum [ 42 ];
+    merge = enumString.typeMerge enumInt.functor;
     multiple = merge;
     priorities = merge;
     string = enum "Not a list";
   };
 
   config = {
-    enum_string = "foo";
-    enum_int = 42;
+    enumString = "foo";
+    enumInt = 42;
     multiple = mkMerge [
       "foo"
       42
diff --git a/lib/tests/modules/enumWith.nix b/lib/tests/modules/enumWith.nix
index f268b4a8d130..c1a4d7ec7d36 100644
--- a/lib/tests/modules/enumWith.nix
+++ b/lib/tests/modules/enumWith.nix
@@ -3,20 +3,19 @@ with lib;
 with types;
 {
   options = mapAttrs (_: type: mkOption { inherit type; }) rec {
-    enum_string = enumAttrs { "foo" = "f"; };
-    enum_int = enumWith [ (nameValuePair 42 24) ];
-    merge = enum_string.typeMerge enum_int.functor;
+    enumString = enumAttrs { "foo" = "f"; };
+    enumInt = enumWith [ (attrsets.keyValuePair 42 24) ];
+    merge = enumString.typeMerge enumInt.functor;
     multiple = merge;
     priorities = merge;
-    string_attrs = enumAttrs "Not a list";
+    stringAttrs = enumAttrs "Not a list";
     string = enumWith "Not a list";
-    missing = enumWith [ { name = "some"; } ];
-    duplicate = enumWith [ (nameValuePair 42 24) (nameValuePair 42 24) ];
+    missing = enumWith [ { key = "some"; } ];
   };
 
   config = {
-    enum_string = "foo";
-    enum_int = 42;
+    enumString = "foo";
+    enumInt = 42;
     multiple = mkMerge [
       "foo"
       42
@@ -26,9 +25,8 @@ with types;
       "foo"
       (mkForce 42)
     ];
-    string_attrs = null;
+    stringAttrs = null;
     string = null;
     missing = null;
-    duplicate = null;
   };
 }
diff --git a/lib/types.nix b/lib/types.nix
index 837a130ecc0e..8338580e52d8 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -38,6 +38,7 @@ let
     catAttrs
     filterAttrs
     hasAttr
+    keyValuePair
     mapAttrs
     mapAttrsToList
     nameValuePair
@@ -63,6 +64,7 @@ let
     ;
   inherit (lib.trivial)
     boolToString
+    concat
     ;
 
   inherit (lib.modules)
@@ -826,64 +828,57 @@ rec {
 
     # A value from a set of allowed ones.
     enum = values:
-      #assert lib.assertMsg (isList values)
-      #  "enum: `values` must be a list: ${toPretty {} values}";
-      enumWith (map (v: nameValuePair v v) (lib.unique values));
+      if (! isList values) # Keep laziness
+      then throw "enum: `values` is not a list: ${builtins.typeOf values}: ${toPretty {} values}"
+      else enumWith (map (v: keyValuePair v v) values);
 
-    # A type that takes one attribute name of the attrset `attrs` and maps it to it's value
+    # A type that accepts the attribute names of `attrs`,
+    # and returns an option value that corresponds to the attribute value
     enumAttrs = attrs:
-      #assert lib.assertMsg (isAttrs attrs)
-      #  "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
-      enumWith (mapAttrsToList nameValuePair attrs);
+      if (! isAttrs attrs) # Keep laziness
+      then throw "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}"
+      else enumWith (mapAttrsToList keyValuePair attrs);
 
-    # A type that takes one value of attribute `name` from any attribute set
-    # in the list `mapping` and maps it to value of attribute `value`
-    enumWith = mapping:
-      let
-        names = catAttrs "name" mapping;
-
-        show = v:
-          if isString v then ''"${v}"''
-          else if isInt v then toString v
-          else if isBool v then boolToString v
-          else "<${builtins.typeOf v}>";
-        showMapping = v:
-          if v.name == v.value
-          then show v.name
-          else "${show v.name}(${show v.value})";
-      in
-      #assert lib.assertMsg (isList mapping)
-      #  "enumWith: Mapping must be a list: ${toPretty {} mapping}";
-      #assert lib.assertMsg (all (v: v ? name && v ? value) mapping)
-      #  "enumWith: Some of the mappings missing `name` or `value` attribute: ${toPretty {} mapping}";
-      #assert lib.assertMsg (names == lib.unique names)
-      #  "enumWith: Some of the mappings are duplicated: ${toPretty {} mapping}";
+    # A type that accepts the attribute `key` of attribute sets in list `keyValues`,
+    # and returns an option value that corresponds to the attribute `value`,
+    enumWith = keyValues:
       mkOptionType rec {
         name = "enumWith";
         description =
+          let
+            show = v:
+              if isString v then ''"${v}"''
+              else if isInt v then toString v
+              else if isBool v then boolToString v
+              else "<${builtins.typeOf v}>";
+            showkeyValues = v:
+              if v.key == v.value
+              then show v.key
+              else "${show v.key}(${show v.value})";
+          in
           # Length 0 or 1 enums may occur in a design pattern with type merging
           # where an "interface" module declares an empty enum and other modules
           # provide implementations, each extending the enum with their own
           # identifier.
-          if mapping == [] then
+          if keyValues == [] then
             "impossible (empty enum)"
-          else if length mapping == 1 then
-            "value ${showMapping (head mapping)} (singular enum)"
+          else if length keyValues == 1 then
+            "value ${showkeyValues (head keyValues)} (singular enum)"
           else
-            "one of ${concatMapStringsSep ", " showMapping mapping}";
+            "one of ${concatMapStringsSep ", " showkeyValues keyValues}";
         descriptionClass =
-          if length mapping < 2
+          if length keyValues < 2
           then "noun"
           else "conjunction";
-        check = flip elem names;
+        check =
+          assert lib.assertMsg (isList keyValues)
+            "enumWith: `keyValues` is not a list: ${builtins.typeOf keyValues}: ${toPretty {} keyValues}";
+          assert lib.assertMsg (all (v: v ? key && v ? value) keyValues)
+            "enumWith: Some attrset in list `keyValues` is missing `key` or `value` attribute: ${toPretty {} keyValues}";
+          flip elem (catAttrs "key" keyValues);
         merge = loc: defs:
-          (findFirst (v: v.name == (mergeEqualOption loc defs)) {} mapping).value;
-        functor = { inherit name mapping; };
-        typeMerge = other:
-          if name == other.name
-            && names == subtractLists (catAttrs "name" other.mapping) names
-          then enumWith (mapping ++ other.mapping)
-          else null;
+          (findFirst (v: v.key == (mergeEqualOption loc defs)) {} keyValues).value;
+        functor = (defaultFunctor name) // { type = enumWith; payload = keyValues; binOp = concat; };
       };
 
     # Either value of type `t1` or `t2`.
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index dc014d325ca1..f3f9ea515b02 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -37,15 +37,16 @@ merging is handled.
 
 `types.enumAttrs` *`attrs`*
 
-:   A type that takes one attribute name of the attrset *`attrs`* and maps it
-    to it's value, e.g. `types.enumAttrs { "name" = "value"; ... }`.
-    Multiple definitions cannot be merged.
+:   A type that accepts the attribute names of *`attrs`*, and returns an option value
+    that corresponds to the attribute value, e.g. `types.enumAttrs { "key" = "value"; ... }`,
+    `"key"` is a valid definition, and the option value would be `"value"`.
 
-`types.enumWith` *`mapping`*
-:   A type that takes one value of attribute `name` from any attribute set
-    in the list *`mapping`* and maps it to value of attribute *`value`*,
-    e.g. `types.enumWith [ { name = "name"; value = "value"; } ... ]`.
-    Multiple definitions cannot be merged.
+`types.enumWith` *`keyValues`*
+
+:   A type that accepts the attribute `key` of attribute sets in list *`keyValues`*,
+    and returns an option value that corresponds to the attribute `value`,
+    e.g. `types.enumWith [ { key = "foo"; value = "bar"; } ... ]`,
+    `"foo"` is a valid definition, and the option value would be `"bar"`.
 
 `types.anything`
 

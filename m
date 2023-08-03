From: "one-d-wide" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib/types: extend `enumWith` to all values
Date: Thu, 03 Aug 2023 09:41:51 +0000
Message-ID: <246939.patch.53ca558f7205@nixpkgs.nixlore.dev>
In-Reply-To: <246939@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939/commits/53ca558f7205fc229d24099af9c698c774a1b766
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                          | 23 ++++--
 lib/tests/modules/enum.nix                    | 28 +++++++
 lib/tests/modules/enumMap.nix                 | 35 ---------
 lib/tests/modules/enumWith.nix                | 34 +++++++++
 lib/types.nix                                 | 74 +++++++++++++------
 .../development/option-types.section.md       | 12 ++-
 6 files changed, 141 insertions(+), 65 deletions(-)
 create mode 100644 lib/tests/modules/enum.nix
 delete mode 100644 lib/tests/modules/enumMap.nix
 create mode 100644 lib/tests/modules/enumWith.nix

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 8fa907cb438c..18af2312d587 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -439,11 +439,24 @@ checkConfigOutput '^"The option `a\.b. defined in `.*/doRename-warnings\.nix. ha
 checkConfigOutput '^"pear"$' config.once.raw ./merge-module-with-key.nix
 checkConfigOutput '^"pear\\npear"$' config.twice.raw ./merge-module-with-key.nix
 
-# types.enumMap
-checkConfigOutput "bar" config.map ./enumMap.nix
-checkConfigError "The option \`multiple\' has conflicting definition values" config.multiple ./enumMap.nix
-checkConfigOutput "foo" config.merge ./enumMap.nix
-checkConfigOutput "foo" config.priorities ./enumMap.nix
+# types.enum
+checkConfigOutput '^"foo"$' config.enum_string ./enum.nix
+checkConfigOutput '^42$' config.enum_int ./enum.nix
+checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enum.nix
+checkConfigOutput '^42$' config.merge ./enum.nix
+checkConfigOutput '^42$' config.priorities ./enum.nix
+checkConfigError 'enum: `values` must be a list' config.string ./enum.nix
+
+# types.enumWith
+checkConfigOutput '^"f"$' config.enum_string ./enumWith.nix
+checkConfigOutput '^24$' config.enum_int ./enumWith.nix
+checkConfigError 'The option .multiple. has conflicting definition values' config.multiple ./enumWith.nix
+checkConfigOutput '^24$' config.merge ./enumWith.nix
+checkConfigOutput '^24$' config.priorities ./enumWith.nix
+checkConfigError 'enumAttrs: `attrs` must be an attribute set' config.string_attrs ./enumWith.nix
+checkConfigError 'enumWith: Mapping must be a list' config.string ./enumWith.nix
+checkConfigError 'enumWith: Some of the mappings missing `name` or `value` attribute' config.missing ./enumWith.nix
+checkConfigError 'enumWith: Some of the mappings are duplicated' config.duplicate ./enumWith.nix
 
 cat <<EOF
 ====== module tests ======
diff --git a/lib/tests/modules/enum.nix b/lib/tests/modules/enum.nix
new file mode 100644
index 000000000000..6e6681ab2014
--- /dev/null
+++ b/lib/tests/modules/enum.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+with lib;
+with types;
+{
+  options = mapAttrs (_: type: mkOption { inherit type; }) rec {
+    enum_string = enum [ "foo" ];
+    enum_int = enum [ 42 ];
+    merge = enum_string.typeMerge enum_int.functor;
+    multiple = merge;
+    priorities = merge;
+    string = enum "Not a list";
+  };
+
+  config = {
+    enum_string = "foo";
+    enum_int = 42;
+    multiple = mkMerge [
+      "foo"
+      42
+    ];
+    merge = 42;
+    priorities = mkMerge [
+      "foo"
+      (mkForce 42)
+    ];
+    string = null;
+  };
+}
diff --git a/lib/tests/modules/enumMap.nix b/lib/tests/modules/enumMap.nix
deleted file mode 100644
index 5e3e1a8b1a35..000000000000
--- a/lib/tests/modules/enumMap.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, ... }:
-let
-  foo_bar = lib.types.enumMap { "foo" = "bar"; };
-  bar_foo = lib.types.enumMap { "bar" = "foo"; };
-  merged = lib.defaultTypeMerge foo_bar.functor bar_foo.functor;
-in
-{
-  options = {
-    map = lib.mkOption {
-      type = foo_bar;
-    };
-    multiple = lib.mkOption {
-      type = merged;
-    };
-    merge = lib.mkOption {
-      type = merged;
-    };
-    priorities = lib.mkOption {
-      type = merged;
-    };
-  };
-
-  config = {
-    map = "foo";
-    multiple = lib.mkMerge [
-      "foo"
-      "bar"
-    ];
-    merge = "bar";
-    priorities = lib.mkMerge [
-      "foo"
-      (lib.mkForce "bar")
-    ];
-  };
-}
diff --git a/lib/tests/modules/enumWith.nix b/lib/tests/modules/enumWith.nix
new file mode 100644
index 000000000000..f268b4a8d130
--- /dev/null
+++ b/lib/tests/modules/enumWith.nix
@@ -0,0 +1,34 @@
+{ lib, ... }:
+with lib;
+with types;
+{
+  options = mapAttrs (_: type: mkOption { inherit type; }) rec {
+    enum_string = enumAttrs { "foo" = "f"; };
+    enum_int = enumWith [ (nameValuePair 42 24) ];
+    merge = enum_string.typeMerge enum_int.functor;
+    multiple = merge;
+    priorities = merge;
+    string_attrs = enumAttrs "Not a list";
+    string = enumWith "Not a list";
+    missing = enumWith [ { name = "some"; } ];
+    duplicate = enumWith [ (nameValuePair 42 24) (nameValuePair 42 24) ];
+  };
+
+  config = {
+    enum_string = "foo";
+    enum_int = 42;
+    multiple = mkMerge [
+      "foo"
+      42
+    ];
+    merge = 42;
+    priorities = mkMerge [
+      "foo"
+      (mkForce 42)
+    ];
+    string_attrs = null;
+    string = null;
+    missing = null;
+    duplicate = null;
+  };
+}
diff --git a/lib/types.nix b/lib/types.nix
index 70222c79f77f..5fc7a186fd44 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -24,18 +24,23 @@ let
     count
     elemAt
     filter
+    findFirst
     foldl'
     head
     imap1
     last
     length
+    subtractLists
     tail
     ;
   inherit (lib.attrsets)
     attrNames
+    catAttrs
     filterAttrs
     hasAttr
     mapAttrs
+    mapAttrsToList
+    nameValuePair
     optionalAttrs
     zipAttrsWith
     ;
@@ -65,6 +70,9 @@ let
     fixupOptionType
     mergeOptionDecls
     ;
+  inherit (lib.generators)
+    toPretty
+    ;
   outer_types =
 rec {
   isType = type: x: (x._type or "") == type;
@@ -818,42 +826,64 @@ rec {
 
     # A value from a set of allowed ones.
     enum = values:
+      assert lib.assertMsg (isList values)
+        "enum: `values` must be a list: ${toPretty {} values}";
+      enumWith (map (v: nameValuePair v v) (lib.unique values));
+
+    # A type that takes one attribute name of the attrset `attrs` and maps it to it's value
+    enumAttrs = attrs:
+      assert lib.assertMsg (isAttrs attrs)
+        "enumAttrs: `attrs` must be an attribute set: ${toPretty {} attrs}";
+      enumWith (mapAttrsToList nameValuePair attrs);
+
+    # A type that takes one value of attribute `name` from any attribute set
+    # in the list `mapping` and maps it to value of attribute `value`
+    enumWith = mapping:
       let
-        inherit (lib.lists) unique;
+        names = catAttrs "name" mapping;
+
         show = v:
-               if builtins.isString v then ''"${v}"''
-          else if builtins.isInt v then builtins.toString v
-          else if builtins.isBool v then boolToString v
-          else ''<${builtins.typeOf v}>'';
+          if isString v then ''"${v}"''
+          else if isInt v then toString v
+          else if isBool v then boolToString v
+          else "<${builtins.typeOf v}>";
+        showMapping = v:
+          if v.name == v.value
+          then show v.name
+          else "${show v.name}(${show v.value})";
       in
+      assert lib.assertMsg (isList mapping)
+        "enumWith: Mapping must be a list: ${toPretty {} mapping}";
+      assert lib.assertMsg (all (v: v ? name && v ? value) mapping)
+        "enumWith: Some of the mappings missing `name` or `value` attribute: ${toPretty {} mapping}";
+      assert lib.assertMsg (names == lib.unique names)
+        "enumWith: Some of the mappings are duplicated: ${toPretty {} mapping}";
       mkOptionType rec {
-        name = "enum";
+        name = "enumWith";
         description =
           # Length 0 or 1 enums may occur in a design pattern with type merging
           # where an "interface" module declares an empty enum and other modules
           # provide implementations, each extending the enum with their own
           # identifier.
-          if values == [] then
+          if mapping == [] then
             "impossible (empty enum)"
-          else if builtins.length values == 1 then
-            "value ${show (builtins.head values)} (singular enum)"
+          else if length mapping == 1 then
+            "value ${showMapping (head mapping)} (singular enum)"
           else
-            "one of ${concatMapStringsSep ", " show values}";
+            "one of ${concatMapStringsSep ", " showMapping mapping}";
         descriptionClass =
-          if builtins.length values < 2
+          if length mapping < 2
           then "noun"
           else "conjunction";
-        check = flip elem values;
-        merge = mergeEqualOption;
-        functor = (defaultFunctor name) // { payload = values; binOp = a: b: unique (a ++ b); };
-      };
-
-    # Similar to `enum (attrNames mapping)` but merges to `mapping.${name}`
-    enumMap = mapping:
-      enum (attrNames mapping) // rec {
-        name = "enumMap";
-        merge = loc: defs: mapping.${mergeEqualOption loc defs};
-        functor = (defaultFunctor name) // { type = enumMap; payload = mapping; binOp = a: b: a // b; };
+        check = flip elem names;
+        merge = loc: defs:
+          (findFirst (v: v.name == (mergeEqualOption loc defs)) {} mapping).value;
+        functor = { inherit name mapping; };
+        typeMerge = other:
+          if name == other.name
+            && names == subtractLists (catAttrs "name" other.mapping) names
+          then enumWith (mapping ++ other.mapping)
+          else null;
       };
 
     # Either value of type `t1` or `t2`.
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index c1d6490e64cd..dc014d325ca1 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -35,10 +35,16 @@ merging is handled.
 :   One element of the list *`l`*, e.g. `types.enum [ "left" "right" ]`.
     Multiple definitions cannot be merged.
 
-`types.enumMap` *`a`*
+`types.enumAttrs` *`attrs`*
 
-:   A type that takes one attribute name of the set *`a`* and maps it
-    to it's value, e.g. `types.enumMap { "name" = "value"; ... }`.
+:   A type that takes one attribute name of the attrset *`attrs`* and maps it
+    to it's value, e.g. `types.enumAttrs { "name" = "value"; ... }`.
+    Multiple definitions cannot be merged.
+
+`types.enumWith` *`mapping`*
+:   A type that takes one value of attribute `name` from any attribute set
+    in the list *`mapping`* and maps it to value of attribute *`value`*,
+    e.g. `types.enumWith [ { name = "name"; value = "value"; } ... ]`.
     Multiple definitions cannot be merged.
 
 `types.anything`

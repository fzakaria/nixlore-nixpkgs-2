From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] lib: remove unused bindings
Date: Thu, 09 Dec 2021 17:46:54 +0000
Message-ID: <149892.patch.0c0bed044641@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/0c0bed04464122b15181ea63c9236355f85dafd5
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix                              |  4 ++--
 lib/debug.nix                                 |  2 +-
 lib/fixed-points.nix                          |  2 +-
 lib/generators.nix                            |  6 ++---
 lib/meta.nix                                  |  4 ++--
 lib/modules.nix                               | 18 +++++++--------
 lib/options.nix                               | 11 +++++-----
 lib/sources.nix                               |  2 +-
 lib/systems/default.nix                       |  4 ++--
 lib/tests/maintainers.nix                     |  2 +-
 lib/tests/misc.nix                            | 16 +++++++-------
 .../alias-with-priority-can-override.nix      |  6 ++---
 lib/tests/modules/alias-with-priority.nix     |  6 ++---
 .../modules/define-_module-args-custom.nix    |  2 +-
 .../modules/define-enable-with-custom-arg.nix |  2 +-
 lib/tests/modules/disable-declare-enable.nix  |  2 +-
 lib/tests/modules/disable-define-enable.nix   |  2 +-
 lib/tests/modules/disable-enable-modules.nix  |  2 +-
 lib/tests/modules/import-from-store.nix       |  2 +-
 .../modules/types-anything/functions.nix      |  2 +-
 lib/trivial.nix                               |  4 ++--
 lib/types.nix                                 | 22 +++++++++----------
 22 files changed, 61 insertions(+), 62 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 516fdd8d33fd..e881effbb225 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -369,7 +369,7 @@ rec {
          { n = { a = "A"; m = { b = "B"; c = "C"; }; }; d = "D"; }
        => { n = { a = "n-a-A"; m = { b = "n-m-b-B"; c = "n-m-c-C"; }; }; d = "d-D"; }
   */
-  mapAttrsRecursive = mapAttrsRecursiveCond (as: true);
+  mapAttrsRecursive = mapAttrsRecursiveCond (_as: true);
 
 
   /* Like `mapAttrsRecursive', but it takes an additional predicate
@@ -483,7 +483,7 @@ rec {
       zipAttrs [{a = "x";} {a = "y"; b = "z";}]
       => { a = ["x" "y"]; b = ["z"] }
   */
-  zipAttrs = zipAttrsWith (name: values: values);
+  zipAttrs = zipAttrsWith (_name: values: values);
 
   /* Does the same as the update operator '//' except that attributes are
      merged until the given predicate is verified.  The predicate should
diff --git a/lib/debug.nix b/lib/debug.nix
index e3ca3352397e..23d804f87e2c 100644
--- a/lib/debug.nix
+++ b/lib/debug.nix
@@ -201,7 +201,7 @@ rec {
      Example:
        { testX = allTrue [ true ]; }
   */
-  testAllTrue = expr: { inherit expr; expected = map (x: true) expr; };
+  testAllTrue = expr: { inherit expr; expected = map (_x: true) expr; };
 
 
   # -- DEPRECATED --
diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index bf1567a22a66..280cdebb98cd 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -84,7 +84,7 @@ rec {
   # composeManyExtensions : [packageSet -> packageSet -> packageSet] -> packageSet -> packageSet -> packageSet
   #                          ^final        ^prev         ^overrides     ^final        ^prev         ^overrides
   composeManyExtensions =
-    lib.foldr (x: y: composeExtensions x y) (final: prev: {});
+    lib.foldr (x: y: composeExtensions x y) (_final: _prev: {});
 
   # Create an overridable, recursive attribute set. For example:
   #
diff --git a/lib/generators.nix b/lib/generators.nix
index 79ae9055ce3d..89ba42418e1b 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -198,7 +198,7 @@ rec {
   toYAML = {}@args: toJSON args;
 
   withRecursion =
-    args@{
+    {
       /* If this option is not null, the given value will stop evaluating at a certain depth */
       depthLimit
       /* If this option is true, an error will be thrown, if a certain given depth is exceeded */
@@ -232,7 +232,7 @@ rec {
     allowPrettyValues ? false,
     /* If this option is true, the output is indented with newlines for attribute sets and lists */
     multiline ? true
-  }@args:
+  }:
     let
     go = indent: v: with builtins;
     let     isPath   = v: typeOf v == "path";
@@ -286,7 +286,7 @@ rec {
 
   # PLIST handling
   toPlist = {}: v: let
-    isFloat = builtins.isFloat or (x: false);
+    isFloat = builtins.isFloat or (_x: false);
     expr = ind: x:  with builtins;
       if x == null  then "" else
       if isBool x   then bool ind x else
diff --git a/lib/meta.nix b/lib/meta.nix
index 5b1f7ee5ff2d..5b8c50df0cd9 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -43,7 +43,7 @@ rec {
 
   /* Apply a function to each derivation and only to derivations in an attrset.
   */
-  mapDerivationAttrset = f: set: lib.mapAttrs (name: pkg: if lib.isDerivation pkg then (f pkg) else pkg) set;
+  mapDerivationAttrset = f: set: lib.mapAttrs (_name: pkg: if lib.isDerivation pkg then (f pkg) else pkg) set;
 
   /* Set the nix-env priority of the package.
   */
@@ -119,7 +119,7 @@ rec {
   */
   getLicenseFromSpdxId =
     let
-      spdxLicenses = lib.mapAttrs (id: ls: assert lib.length ls == 1; builtins.head ls)
+      spdxLicenses = lib.mapAttrs (_id: ls: assert lib.length ls == 1; builtins.head ls)
         (lib.groupBy (l: lib.toLower l.spdxId) (lib.filter (l: l ? spdxId) (lib.attrValues lib.licenses)));
     in licstr:
       spdxLicenses.${ lib.toLower licstr } or (
diff --git a/lib/modules.nix b/lib/modules.nix
index 894104cc5790..1130f5329d5d 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -383,7 +383,7 @@ rec {
         config = addFreeformType (addMeta (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType"]));
       };
 
-  applyModuleArgsIfFunction = key: f: args@{ config, options, lib, ... }: if isFunction f then
+  applyModuleArgsIfFunction = key: f: args@{ config, lib, ... }: if isFunction f then
     let
       # Module arguments are resolved in a strict manner when attribute set
       # deconstruction is used.  As the arguments are now defined with the
@@ -460,7 +460,7 @@ rec {
         }
       */
       byName = attr: f: modules:
-        zipAttrsWith (n: concatLists)
+        zipAttrsWith (_n: concatLists)
           (map (module: let subtree = module.${attr}; in
               if !(builtins.isAttrs subtree) then
                 throw ''
@@ -473,7 +473,7 @@ rec {
                   this option by e.g. referring to `man 5 configuration.nix'!
                 ''
               else
-                mapAttrs (n: f module) subtree
+                mapAttrs (_n: f module) subtree
               ) modules);
       # an attrset 'name' => list of submodules that declare ‘name’.
       declsByName = byName "options" (module: option:
@@ -546,12 +546,12 @@ rec {
           else
             mergeModules' loc decls defns) declsByName;
 
-      matchedOptions = mapAttrs (n: v: v.matchedOptions) resultsByName;
+      matchedOptions = mapAttrs (_n: v: v.matchedOptions) resultsByName;
 
       # an attrset 'name' => list of unmatched definitions for 'name'
       unmatchedDefnsByName =
         # Propagate all unmatched definitions from nested option sets
-        mapAttrs (n: v: v.unmatchedDefns) resultsByName
+        mapAttrs (_n: v: v.unmatchedDefns) resultsByName
         # Plus the definitions for the current prefix that don't have a matching option
         // removeAttrs defnsByName' (attrNames matchedOptions);
     in {
@@ -720,9 +720,9 @@ rec {
     if cfg._type or "" == "merge" then
       concatMap pushDownProperties cfg.contents
     else if cfg._type or "" == "if" then
-      map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
+      map (mapAttrs (_n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
     else if cfg._type or "" == "override" then
-      map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
+      map (mapAttrs (_n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
     else # FIXME: handle mkOrder?
       [ cfg ];
 
@@ -900,7 +900,7 @@ rec {
     { options, ... }:
     { options = setAttrByPath optionName (mkOption {
         visible = false;
-        apply = x: throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
+        apply = _x: throw "The option `${showOption optionName}' can no longer be used since it's been removed. ${replacementInstructions}";
       });
       config.assertions =
         let opt = getAttrFromPath optionName options; in [{
@@ -1070,7 +1070,7 @@ rec {
       options = setAttrByPath from (mkOption {
         inherit visible;
         description = "Alias of <option>${showOption to}</option>.";
-        apply = x: use (toOf config);
+        apply = _x: use (toOf config);
       } // optionalAttrs (toType != null) {
         type = toType;
       });
diff --git a/lib/options.nix b/lib/options.nix
index 8d0801775c46..ada4e7bf8494 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -7,7 +7,6 @@ let
     collect
     concatLists
     concatMap
-    elemAt
     filter
     foldl'
     head
@@ -153,10 +152,10 @@ rec {
     description = "Sink for option definitions.";
     type = mkOptionType {
       name = "sink";
-      check = x: true;
-      merge = loc: defs: false;
+      check = _x: true;
+      merge = _loc: _defs: false;
     };
-    apply = x: throw "Option value is not readable because the option is not declared.";
+    apply = _x: throw "Option value is not readable because the option is not declared.";
   } // attrs);
 
   mergeDefaultOption = loc: defs:
@@ -215,7 +214,7 @@ rec {
   # the set generated with filterOptionSets.
   optionAttrSetToDocList = optionAttrSetToDocList' [];
 
-  optionAttrSetToDocList' = prefix: options:
+  optionAttrSetToDocList' = _prefix: options:
     concatMap (opt:
       let
         docOption = rec {
@@ -256,7 +255,7 @@ rec {
     if isDerivation x then
       { type = "derivation"; drvPath = x.name; outPath = x.name; name = x.name; }
     else if isList x then map scrubOptionValue x
-    else if isAttrs x then mapAttrs (n: v: scrubOptionValue v) (removeAttrs x ["_args"])
+    else if isAttrs x then mapAttrs (_n: v: scrubOptionValue v) (removeAttrs x ["_args"])
     else x;
 
 
diff --git a/lib/sources.nix b/lib/sources.nix
index 343449d9a603..92f4d91ddca5 100644
--- a/lib/sources.nix
+++ b/lib/sources.nix
@@ -140,7 +140,7 @@ let
       isFiltered = src ? _isLibCleanSourceWith;
       origSrc = if isFiltered then src.origSrc else src;
     in lib.cleanSourceWith {
-      filter = (path: type:
+      filter = (path: _type:
         let relPath = lib.removePrefix (toString origSrc + "/") (toString path);
         in lib.any (re: match re relPath != null) regexes);
       inherit src;
diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 7ddd5b8a5812..c36f693dd762 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -171,8 +171,8 @@ rec {
         then "${pkgs.mmixware}/bin/mmix"
         else throw "Don't know how to run ${final.config} executables.";
 
-    } // mapAttrs (n: v: v final.parsed) inspect.predicates
-      // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
+    } // mapAttrs (_n: v: v final.parsed) inspect.predicates
+      // mapAttrs (_n: v: v final.gcc.arch or "default") architectures.predicates
       // args;
   in assert final.useAndroidPrebuilt -> final.isAndroid;
      assert lib.foldl
diff --git a/lib/tests/maintainers.nix b/lib/tests/maintainers.nix
index 3cbfba569481..cb60ab0b566f 100644
--- a/lib/tests/maintainers.nix
+++ b/lib/tests/maintainers.nix
@@ -8,7 +8,7 @@
 let
   inherit (lib) types;
 
-  maintainerModule = { config, ... }: {
+  maintainerModule = { ... }: {
     options = {
       name = lib.mkOption {
         type = types.str;
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 271119031395..bdc21710caaf 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -79,8 +79,8 @@ runTests {
 
   testComposeExtensions = {
     expr = let obj = makeExtensible (self: { foo = self.bar; });
-               f = self: super: { bar = false; baz = true; };
-               g = self: super: { bar = super.baz or false; };
+               f = _self: _super: { bar = false; baz = true; };
+               g = _self: super: { bar = super.baz or false; };
                f_o_g = composeExtensions f g;
                composed = obj.extend f_o_g;
            in composed.foo;
@@ -88,7 +88,7 @@ runTests {
   };
 
   testComposeManyExtensions0 = {
-    expr = let obj = makeExtensible (self: { foo = true; });
+    expr = let obj = makeExtensible (_self: { foo = true; });
                emptyComposition = composeManyExtensions [];
                composed = obj.extend emptyComposition;
            in composed.foo;
@@ -96,9 +96,9 @@ runTests {
   };
 
   testComposeManyExtensions =
-    let f = self: super: { bar = false; baz = true; };
-        g = self: super: { bar = super.baz or false; };
-        h = self: super: { qux = super.bar or false; };
+    let f = _self: _super: { bar = false; baz = true; };
+        g = _self: super: { bar = super.baz or false; };
+        h = _self: super: { qux = super.bar or false; };
         obj = makeExtensible (self: { foo = self.qux; });
     in {
     expr = let composition = composeManyExtensions [f g h];
@@ -133,7 +133,7 @@ runTests {
   };
 
   testFunctionArgsFunctor = {
-    expr = functionArgs { __functor = self: { a, b }: null; };
+    expr = functionArgs { __functor = _self: { a, b }: null; };
     expected = { a = false; b = false; };
   };
 
@@ -333,7 +333,7 @@ runTests {
 
   # code from the example
   testRecursiveUpdateUntil = {
-    expr = recursiveUpdateUntil (path: l: r: path == ["foo"]) {
+    expr = recursiveUpdateUntil (path: _l: _r: path == ["foo"]) {
       # first attribute set
       foo.bar = 1;
       foo.baz = 2;
diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
index 9a18c9d9f613..5f559c95b5bc 100644
--- a/lib/tests/modules/alias-with-priority-can-override.nix
+++ b/lib/tests/modules/alias-with-priority-can-override.nix
@@ -4,7 +4,7 @@
 # This test shows that an alias with a high priority is able to override
 # a non-aliased option.
 
-{ config, lib, ... }:
+{ lib, ... }:
 
 with lib;
 
@@ -39,14 +39,14 @@ with lib;
 
     # Disable the aliased option with a high priority so it
     # should override the next import.
-    ( { config, lib, ... }:
+    ( { lib, ... }:
       {
         enableAlias = lib.mkForce false;
       }
     )
 
     # Enable the normal (non-aliased) option.
-    ( { config, lib, ... }:
+    ( { ... }:
       {
         enable = true;
       }
diff --git a/lib/tests/modules/alias-with-priority.nix b/lib/tests/modules/alias-with-priority.nix
index a35a06fc6974..20afbe760b37 100644
--- a/lib/tests/modules/alias-with-priority.nix
+++ b/lib/tests/modules/alias-with-priority.nix
@@ -4,7 +4,7 @@
 # This test shows that an alias with a low priority is able to be overridden
 # with a non-aliased option.
 
-{ config, lib, ... }:
+{ lib, ... }:
 
 with lib;
 
@@ -39,14 +39,14 @@ with lib;
 
     # Disable the aliased option, but with a default (low) priority so it
     # should be able to be overridden by the next import.
-    ( { config, lib, ... }:
+    ( { lib, ... }:
       {
         enableAlias = lib.mkDefault false;
       }
     )
 
     # Enable the normal (non-aliased) option.
-    ( { config, lib, ... }:
+    ( { ... }:
       {
         enable = true;
       }
diff --git a/lib/tests/modules/define-_module-args-custom.nix b/lib/tests/modules/define-_module-args-custom.nix
index e565fd215a57..8e53e84c042b 100644
--- a/lib/tests/modules/define-_module-args-custom.nix
+++ b/lib/tests/modules/define-_module-args-custom.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 
 {
   config = {
diff --git a/lib/tests/modules/define-enable-with-custom-arg.nix b/lib/tests/modules/define-enable-with-custom-arg.nix
index 7da74671d148..9794bf8edf9e 100644
--- a/lib/tests/modules/define-enable-with-custom-arg.nix
+++ b/lib/tests/modules/define-enable-with-custom-arg.nix
@@ -1,4 +1,4 @@
-{ lib, custom, ... }:
+{ custom, ... }:
 
 {
   config = {
diff --git a/lib/tests/modules/disable-declare-enable.nix b/lib/tests/modules/disable-declare-enable.nix
index a373ee7e550e..19d2e13c786a 100644
--- a/lib/tests/modules/disable-declare-enable.nix
+++ b/lib/tests/modules/disable-declare-enable.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 
 {
   disabledModules = [ ./declare-enable.nix ];
diff --git a/lib/tests/modules/disable-define-enable.nix b/lib/tests/modules/disable-define-enable.nix
index 0d84a7c3cb6c..67fefa733586 100644
--- a/lib/tests/modules/disable-define-enable.nix
+++ b/lib/tests/modules/disable-define-enable.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 
 {
   disabledModules = [ ./define-enable.nix ];
diff --git a/lib/tests/modules/disable-enable-modules.nix b/lib/tests/modules/disable-enable-modules.nix
index c325f4e07431..af4d7e60b984 100644
--- a/lib/tests/modules/disable-enable-modules.nix
+++ b/lib/tests/modules/disable-enable-modules.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 
 {
   disabledModules = [ "define-enable.nix" "declare-enable.nix" ];
diff --git a/lib/tests/modules/import-from-store.nix b/lib/tests/modules/import-from-store.nix
index f5af22432ce1..c45ccbed76b6 100644
--- a/lib/tests/modules/import-from-store.nix
+++ b/lib/tests/modules/import-from-store.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 {
 
   imports = [
diff --git a/lib/tests/modules/types-anything/functions.nix b/lib/tests/modules/types-anything/functions.nix
index 21edd4aff9c4..5194784c01ee 100644
--- a/lib/tests/modules/types-anything/functions.nix
+++ b/lib/tests/modules/types-anything/functions.nix
@@ -5,7 +5,7 @@
   };
 
   options.applied = lib.mkOption {
-    default = lib.mapAttrs (name: fun: fun null) config.value;
+    default = lib.mapAttrs (_name: fun: fun null) config.value;
   };
 
   config = lib.mkMerge [
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 18616a189c26..6af590d3d535 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -27,7 +27,7 @@ rec {
     # Value to return
     x:
     # Value to ignore
-    y: x;
+    _y: x;
 
   /* Pipes a value through a list of functions, left to right.
 
@@ -420,7 +420,7 @@ rec {
   */
   setFunctionArgs = f: args:
     { # TODO: Should we add call-time "type" checking like built in?
-      __functor = self: f;
+      __functor = _self: f;
       __functionArgs = args;
     };
 
diff --git a/lib/types.nix b/lib/types.nix
index 5c4b96310617..79ad9a6b2034 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -102,7 +102,7 @@ rec {
     type    = types.${name} or null;
     wrapped = null;
     payload = null;
-    binOp   = a: b: null;
+    binOp   = _a: _b: null;
   };
 
   isOptionType = isType "option-type";
@@ -114,7 +114,7 @@ rec {
       description ? null
     , # Function applied to each definition that should return true if
       # its type-correct, false otherwise.
-      check ? (x: true)
+      check ? (_x: true)
     , # Merge a list of definitions together into a single value.
       # This function is called with two arguments: the location of
       # the option in the configuration as a list of strings
@@ -129,12 +129,12 @@ rec {
       emptyValue ? {}
     , # Return a flat list of sub-options.  Used to generate
       # documentation.
-      getSubOptions ? prefix: {}
+      getSubOptions ? _prefix: {}
     , # List of modules if any, or null if none.
       getSubModules ? null
     , # Function for building the same option type with a different list of
       # modules.
-      substSubModules ? m: null
+      substSubModules ? _m: null
     , # Function that merge type declarations.
       # internal, takes a functor as argument and returns the merged type.
       # returning null means the type is not mergeable
@@ -176,7 +176,7 @@ rec {
     anything = mkOptionType {
       name = "anything";
       description = "anything";
-      check = value: true;
+      check = _value: true;
       merge = loc: defs:
         let
           getType = value:
@@ -340,7 +340,7 @@ rec {
         else "strings concatenated with ${builtins.toJSON sep}"
       ;
       check = isString;
-      merge = loc: defs: concatStringsSep sep (getValues defs);
+      merge = _loc: defs: concatStringsSep sep (getValues defs);
       functor = (defaultFunctor name) // {
         payload = sep;
         binOp = sepLhs: sepRhs:
@@ -364,7 +364,7 @@ rec {
       name = "attrs";
       description = "attribute set";
       check = isAttrs;
-      merge = loc: foldl' (res: def: res // def.value) {};
+      merge = _loc: foldl' (res: def: res // def.value) {};
       emptyValue = { value = {}; };
     };
 
@@ -429,11 +429,11 @@ rec {
       description = "attribute set of ${elemType.description}s";
       check = isAttrs;
       merge = loc: defs:
-        mapAttrs (n: v: v.value) (filterAttrs (n: v: v ? value) (zipAttrsWith (name: defs:
+        mapAttrs (_n: v: v.value) (filterAttrs (_n: v: v ? value) (zipAttrsWith (name: defs:
             (mergeDefinitions (loc ++ [name]) elemType defs).optionalValue
           )
           # Push down position info.
-          (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs)));
+          (map (def: mapAttrs (_n: v: { inherit (def) file; value = v; }) def.value) defs)));
       emptyValue = { value = {}; };
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
       getSubModules = elemType.getSubModules;
@@ -458,7 +458,7 @@ rec {
           in merged.optionalValue.value or elemType.emptyValue.value or merged.mergedValue
         )
         # Push down position info.
-        (map (def: mapAttrs (n: v: { inherit (def) file; value = v; }) def.value) defs);
+        (map (def: mapAttrs (_n: v: { inherit (def) file; value = v; }) def.value) defs);
       emptyValue = { value = {}; };
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
       getSubModules = elemType.getSubModules;
@@ -743,7 +743,7 @@ rec {
         getSubOptions = finalType.getSubOptions;
         getSubModules = finalType.getSubModules;
         substSubModules = m: coercedTo coercedType coerceFunc (finalType.substSubModules m);
-        typeMerge = t1: t2: null;
+        typeMerge = _t1: _t2: null;
         functor = (defaultFunctor name) // { wrapped = finalType; };
         nestedTypes.coercedType = coercedType;
         nestedTypes.finalType = finalType;

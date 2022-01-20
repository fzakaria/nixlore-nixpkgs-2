From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: Add mkTransform
Date: Thu, 20 Jan 2022 16:36:59 +0000
Message-ID: <155903.patch.fdecf1a2aae9@nixpkgs.nixlore.dev>
In-Reply-To: <155903@nixpkgs.nixlore.dev>
References: <155903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155903/commits/fdecf1a2aae93dce6f76c9ba025e3ee9ed9d6f02
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A means of transforming default values.
---
 lib/default.nix      |  1 +
 lib/modules.nix      | 34 +++++++++++++++++++++++++++++-----
 lib/tests/modules.sh |  4 ++++
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 2dfe62e82a8b..6d2bf735428d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -117,6 +117,7 @@ let
       pushDownProperties dischargeProperties filterOverrides
       sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride
       mkOptionDefault mkDefault mkImageMediaOverride mkForce mkVMOverride
+      mkTransform
       mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
       mkRenamedOptionModule mkMergedOptionModule mkChangedOptionModule
diff --git a/lib/modules.nix b/lib/modules.nix
index c68bbfcaa3e0..60cd305e9045 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -627,7 +627,7 @@ rec {
         ) defs;
 
         # Process mkOverride properties.
-        defs'' = filterOverrides' defs';
+        defs'' = filterOverrides' loc type defs';
 
         # Sort mkOrder properties.
         defs''' =
@@ -681,6 +681,8 @@ rec {
       map (mapAttrs (n: v: mkIf cfg.condition v)) (pushDownProperties cfg.content)
     else if cfg._type or "" == "override" then
       map (mapAttrs (n: v: mkOverride cfg.priority v)) (pushDownProperties cfg.content)
+    else if cfg._type or "" == "transform" then
+      map (mapAttrs (n: v: mkTransform v)) (pushDownProperties cfg.content)
     else # FIXME: handle mkOrder?
       [ cfg ];
 
@@ -727,13 +729,28 @@ rec {
 
      Note that "z" has the default priority 100.
   */
-  filterOverrides = defs: (filterOverrides' defs).values;
-
-  filterOverrides' = defs:
+  filterOverrides = loc: type: defs: (
+    filterOverrides'
+      (throw "filterOverrides does not support mkTransform. Use filterOverrides'.")
+      (throw "filterOverrides does not support mkTransform. Use filterOverrides'.")
+      defs
+  ).values;
+
+  filterOverrides' = loc: type: defs:
     let
       getPrio = def: if def.value._type or "" == "override" then def.value.priority else defaultPriority;
       highestPrio = foldl' (prio: def: min (getPrio def) prio) 9999 defs;
-      strip = def: if def.value._type or "" == "override" then def // { value = def.value.content; } else def;
+      lowerPrioDefs = filter (def: getPrio def > highestPrio) defs;
+      strip = def:
+        if def.value._type or "" == "override"
+        then def // { value = def.value.content or (
+            def.value.function (
+              builtins.addErrorContext
+                "while evaluating lower priority options as input to mkTransform"
+                (mergeDefinitions loc type lowerPrioDefs).mergedValue
+            )
+          ); }
+        else def;
     in {
       values = concatMap (def: if getPrio def == highestPrio then [(strip def)] else []) defs;
       inherit highestPrio;
@@ -802,6 +819,13 @@ rec {
   mkForce = mkOverride 50;
   mkVMOverride = mkOverride 10; # used by ‘nixos-rebuild build-vm’
 
+  # Produce a value based on merged lower priority values.
+  mkTransform = priority: function:
+    {
+      _type = "override";
+      inherit priority function;
+    };
+
   mkFixStrictness = lib.warn "lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls." id;
 
   mkOrder = priority: content:
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 590937da5b8f..76802dbdf197 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -119,6 +119,10 @@ checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-if-foo-e
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-if-enable.nix
 checkConfigOutput '^true$' "$@" ./define-enable.nix ./define-attrsOfSub-foo-enable-if.nix
 
+# Check mkTransform
+checkConfigOutput '42' config.value ./declare-int-positive-value.nix ./define-value-int-positive.nix
+checkConfigOutput '84' config.value ./declare-int-positive-value.nix ./define-value-int-force-twice.nix ./define-value-int-positive.nix
+
 # Check disabledModules with config definitions and option declarations.
 set -- config.enable ./define-enable.nix ./declare-enable.nix
 checkConfigOutput '^true$' "$@"

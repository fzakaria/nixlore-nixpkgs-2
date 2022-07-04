From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/57] nixos/testing: Embrace callTest
Date: Mon, 04 Jul 2022 02:13:20 +0000
Message-ID: <180071.patch.c0ca453108b6@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/c0ca453108b6687f25ce206fbc37c30716422aba
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My conception of its input was wrong. It is quite a useful construct,
even if its name is a bit weird.
The new exposeIntermediateAttrs function is the same pattern, but
applied to the intermediate nodes of the test tree, rather than the
leaves.
---
 nixos/lib/testing-python.nix     |  3 --
 nixos/lib/testing/matrix.nix     | 65 ++++++++++++++++----------------
 nixos/lib/testing/run.nix        | 20 +++++-----
 nixos/release.nix                | 10 ++---
 nixos/tests/all-tests.nix        | 24 ++++++++++--
 nixos/tests/make-test-python.nix |  3 +-
 pkgs/top-level/all-packages.nix  |  6 ++-
 7 files changed, 74 insertions(+), 57 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 0f9c477024ca..fd34fe23d767 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -8,8 +8,6 @@
 , specialArgs ? { }
   # Modules to add to each VM
 , extraConfigurations ? [ ]
-  # Whether the returned attributes must be minimal for hydra
-, hydra ? false
 }:
 
 with pkgs;
@@ -28,7 +26,6 @@ rec {
   extraTestModule = {
     config = {
       hostPkgs = pkgs;
-      minimalResult = hydra;
     };
   };
 
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 0dcd373a4d83..7ff2f99d4f51 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -4,7 +4,7 @@ let
 
   extendModule = module: extendModules { modules = [ module ]; };
 
-  extend = module: (extendModule module).config.result;
+  extend = module: config.callTest ((extendModule module).config.result);
 
   decisionModule = decision@{ name, ... }: {
     options = {
@@ -132,18 +132,39 @@ in
       '';
       type = types.raw;
     };
-    minimalResult = mkOption {
-      type = types.bool;
-      default = false;
+    matrixIsRoot = mkOption {
+      default = true;
+      internal = true;
+    };
+    extend = mkOption {
       description = ''
-        Whether to remove utilities like `extend` from the result.
-
-        We remove these when run on Hydra.
+        A function that allows the test modules to be extended, while returning
+        the matrix result.
       '';
+      readOnly = true;
+      default = extend;
     };
-    matrixIsRoot = mkOption {
-      default = true;
+
+    callTest = mkOption {
+      description = ''
+        A function that select the right attribute(s) from the test config,
+        for the purpose that the config was created.
+      '';
       internal = true;
+      example = lib.literalExpression ''
+        config: config.test
+      '';
+      default = config: config.test;
+    };
+    exposeIntermediateAttrs = mkOption {
+      description = ''
+        A function that adds attributes from `config` to the {option}`result`
+        for the intermediate nodes of the test tree - ie the returned attrsets
+        representing choices.
+      '';
+      type = types.functionTo (types.lazyAttrsOf types.raw);
+      default = config: {};
+      defaultText = lib.literalExpression "config: { }";
     };
   };
   config = {
@@ -195,30 +216,10 @@ in
         nextChoice = (lib.head sortedEnable).name;
       in
       if sortedEnable == [ ]
-      then
-        {
-          # Make a fixed selection of `run` attributes, so we can return
-          # a result attrset spine (names + thunks) without evaluating
-          # anything heavy.
-          # This makes `extend` next to 0-cost.
-          inherit (config.run)
-            outputs
-            out
-            outPath
-            outputName
-            drvPath
-            meta
-            name
-            system
-            type
-            ;
-        }
-        // optionalAttrs (!config.minimalResult) { inherit extend; }
-        // config.passthru
+      then config
       else
         lib.recurseIntoAttrs (
-          optionalAttrs (!config.minimalResult) { inherit extend; }
-          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.choice
-        );
+          lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.module.result) config.matrix.${nextChoice}.choice
+        ) // config.exposeIntermediateAttrs config;
   };
 }
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 273a8e21a44a..a897f470f8b0 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -12,22 +12,22 @@ in
       '';
     };
 
-    run = mkOption {
+    test = mkOption {
       type = types.package;
       description = ''
-        Derivation that runs the test.
+        Derivation that runs the test as its "build" process.
       '';
     };
   };
 
   config = {
-    run = hostPkgs.stdenv.mkDerivation {
-      name = "vm-test-run-${config.name}";
+    test = lib.lazyDerivation { # lazyDerivation improves performance when only passthru items and/or meta are used.
+      derivation = hostPkgs.stdenv.mkDerivation {
+        name = "vm-test-run-${config.name}";
 
-      requiredSystemFeatures = [ "kvm" "nixos-test" ];
+        requiredSystemFeatures = [ "kvm" "nixos-test" ];
 
-      buildCommand =
-        ''
+        buildCommand = ''
           mkdir -p $out
 
           # effectively mute the XMLLogger
@@ -36,9 +36,11 @@ in
           ${config.driver}/bin/nixos-test-driver -o $out
         '';
 
-      passthru = config.passthru;
+        passthru = config.passthru;
 
-      meta = config.meta;
+        meta = config.meta;
+      };
+      inherit (config) passthru meta;
     };
 
     # useful for inspection (debugging / exploration)
diff --git a/nixos/release.nix b/nixos/release.nix
index bbb1f259cb5e..f078d067b776 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -22,9 +22,8 @@ let
     import ./tests/all-tests.nix {
       inherit system;
       pkgs = import ./.. { inherit system; };
-      hydra = true;
-      callTest = t: {
-        ${system} = hydraJob t.test;
+      callTest = config: {
+        ${system} = hydraJob config.test;
       };
     } // {
       # for typechecking of the scripts and evaluation of
@@ -33,9 +32,8 @@ let
         import ./tests/all-tests.nix {
         inherit system;
         pkgs = import ./.. { inherit system; };
-        hydra = true;
-        callTest = t: {
-          ${system} = hydraJob t.test.driver;
+        callTest = config: {
+          ${system} = hydraJob config.driver;
         };
       };
     };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bb606346bf5e..e75c186049cb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,4 +1,17 @@
-{ system, pkgs, callTest, hydra ? false }:
+{ system,
+  pkgs,
+
+  # Projects the test configuration into a the desired value; usually
+  # the test runner: `config: config.test`.
+  callTest,
+
+  # Function that adds attributes to the intermediate attrsets that lead
+  # up to the actual tests, ie the intermediate nodes of the test tree,
+  # uninstantiated test matrix, etc.
+  exposeIntermediateAttrs ?
+    attrs: {},
+
+}:
 # The return value of this function will be an attrset with arbitrary depth and
 # the `anything` returned by callTest at its test leafs.
 # The tests not supported by `system` will be replaced with `{}`, so that
@@ -29,15 +42,18 @@ let
 
   inherit
     (rec {
-      doRunTest = (import ../lib/testing-python.nix { inherit system pkgs hydra; }).runTest;
+      doRunTest = arg: (import ../lib/testing-python.nix { inherit system pkgs; }).runTest {
+        imports = [ arg { inherit exposeIntermediateAttrs callTest; } ];
+      };
       findTests = tree:
         if tree?recurseForDerivations && tree.recurseForDerivations
         then
           mapAttrs
             (k: findTests)
             (builtins.removeAttrs tree ["recurseForDerivations"])
-          // optionalAttrs (!hydra) { recurseForDerivations = true; }
-        else callTest ({ test = tree; });
+          // exposeIntermediateAttrs tree
+        else callTest tree;
+
       runTest = arg: let r = doRunTest arg; in findTests r;
       runTestOn = systems: arg:
         if elem system systems then runTest arg
diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index cfa051b8ac0d..7a96f538d8d7 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,10 +1,9 @@
 f: {
   system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; },
-  hydra ? false,
   ...
 } @ args:
 
-with import ../lib/testing-python.nix { inherit system pkgs hydra; };
+with import ../lib/testing-python.nix { inherit system pkgs; };
 
 makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c79af200a9c5..ba1b6db48927 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -137,7 +137,10 @@ with pkgs;
   nixosTests = import ../../nixos/tests/all-tests.nix {
     inherit pkgs;
     system = stdenv.hostPlatform.system;
-    callTest = t: t.test;
+    callTest = config: config.test // { inherit (config) extend; };
+    exposeIntermediateAttrs = config:
+      recurseIntoAttrs {} //
+      builtins.intersectAttrs { extend = null; } config;
   } // {
     # for typechecking of the scripts and evaluation of
     # the nodes, without running VMs.
@@ -145,6 +148,7 @@ with pkgs;
       inherit pkgs;
       system = stdenv.hostPlatform.system;
       callTest = t: t.test.driver;
+      exposeIntermediateAttrs = config: recurseIntoAttrs {};
     };
   };
 

From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/35] nixos/testing: Embrace callTest
Date: Mon, 06 Jun 2022 14:17:13 +0000
Message-ID: <176557.patch.ba02d18874e4@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/ba02d18874e4092762f68d45b89f73c6faaffcee
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My conception of its input was wrong. It is quite a useful construct,
even if its name is a bit weird.
The new exposeIntermediateAttrs function is the same pattern, but
applied to the intermediate nodes of the test tree, rather than the
leaves.
---
 nixos/lib/testing/matrix.nix    | 65 +++++++++++++++++----------------
 nixos/tests/all-tests.nix       | 13 +++++--
 pkgs/top-level/all-packages.nix |  6 ++-
 3 files changed, 48 insertions(+), 36 deletions(-)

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
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 04bc5bd59745..5e06035ba9fb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -5,6 +5,12 @@
   # the test runner: `config: config.test`.
   callTest,
 
+  # Function that adds attributes to the intermediate attrsets that lead
+  # up to the actual tests, ie the intermediate nodes of the test tree,
+  # uninstantiated test matrix, etc.
+  exposeIntermediateAttrs ?
+    attrs: {},
+
 }:
 # The return value of this function will be an attrset with arbitrary depth and
 # the `anything` returned by callTest at its test leafs.
@@ -45,15 +51,16 @@ let
 
   inherit
     (rec {
-      doRunTest = arg: ((import ../lib/testing-python.nix { inherit system pkgs; }).evalTest {
-        imports = [ arg ];
-      }).config.result;
+      doRunTest = arg: (import ../lib/testing-python.nix { inherit system pkgs; }).runTest {
+        imports = [ arg { inherit exposeIntermediateAttrs callTest; } ];
+      };
       findTests = tree:
         if tree?recurseForDerivations && tree.recurseForDerivations
         then
           mapAttrs
             (k: findTests)
             (builtins.removeAttrs tree ["recurseForDerivations"])
+          // exposeIntermediateAttrs tree
         else callTest tree;
 
       runTest = arg: let r = doRunTest arg; in findTests r;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46a945f44f44..78a0acc168d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -146,13 +146,17 @@ with pkgs;
   nixosTests = import ../../nixos/tests/all-tests.nix {
     inherit pkgs;
     system = stdenv.hostPlatform.system;
-    callTest = config: config.test;
+    callTest = config: config.test // { inherit (config) extend; };
+    exposeIntermediateAttrs = config:
+      recurseIntoAttrs {} //
+      builtins.intersectAttrs { extend = null; } config;
   } // {
     # for typechecking of the scripts and evaluation of
     # the nodes, without running VMs.
     allDrivers = import ../../nixos/tests/all-tests.nix {
       inherit pkgs;
       system = stdenv.hostPlatform.system;
+      exposeIntermediateAttrs = config: recurseIntoAttrs {};
       callTest = config: config.test.driver;
     };
   };

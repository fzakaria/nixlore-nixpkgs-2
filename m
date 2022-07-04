From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/57] nixos/testing: Remove redundant attributes from release.nix (hydra)
Date: Mon, 04 Jul 2022 02:13:03 +0000
Message-ID: <180071.patch.93ab06df11d8@nixpkgs.nixlore.dev>
In-Reply-To: <180071@nixpkgs.nixlore.dev>
References: <180071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180071/commits/93ab06df11d855bab9143df526b7abe5b50162c5
X-GitHub-Login: andrew-hoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix     |  3 +++
 nixos/lib/testing/matrix.nix     | 21 +++++++++++++++------
 nixos/release.nix                |  2 ++
 nixos/tests/all-tests.nix        | 10 +++++++---
 nixos/tests/make-test-python.nix |  3 ++-
 5 files changed, 29 insertions(+), 10 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 930093711316..1aa7986de1d2 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -8,6 +8,8 @@
 , specialArgs ? { }
   # Modules to add to each VM
 , extraConfigurations ? [ ]
+  # Whether the returned attributes must be minimal for hydra
+, hydra ? false
 }:
 
 with pkgs;
@@ -185,6 +187,7 @@ rec {
     {
       config = {
         hostPkgs = pkgs;
+        minimalResult = hydra;
       };
     }
   ];
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index 2b9ab1c7aa1e..0aa8c71a8143 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -1,6 +1,6 @@
 { config, lib, options, extendModules, moduleType, ... }:
 let
-  inherit (lib) mkOption types;
+  inherit (lib) mkOption optionalAttrs types;
 
   extendModule = module: extendModules { modules = [ module ]; };
 
@@ -115,6 +115,15 @@ in
       '';
       type = types.raw;
     };
+    minimalResult = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to remove utilities like `extend` from the result.
+
+        We remove these when run on Hydra.
+      '';
+    };
     _matrixRoot = mkOption {
       default = true;
       internal = true;
@@ -186,13 +195,13 @@ in
             system
             type
             ;
-
-          inherit extend;
-        } // config.passthru
+        }
+        // optionalAttrs (!config.minimalResult) { inherit extend; }
+        // config.passthru
       else
         lib.recurseIntoAttrs (
-          { inherit extend; } //
-          lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.result) config.matrix.${nextChoice}.value
+          optionalAttrs (!config.minimalResult) { inherit extend; }
+          // lib.mapAttrs' (k: v: lib.nameValuePair "${nextChoice}-${k}" v.result) config.matrix.${nextChoice}.value
         );
   };
 }
diff --git a/nixos/release.nix b/nixos/release.nix
index beafdf9ff5bc..bbb1f259cb5e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -22,6 +22,7 @@ let
     import ./tests/all-tests.nix {
       inherit system;
       pkgs = import ./.. { inherit system; };
+      hydra = true;
       callTest = t: {
         ${system} = hydraJob t.test;
       };
@@ -32,6 +33,7 @@ let
         import ./tests/all-tests.nix {
         inherit system;
         pkgs = import ./.. { inherit system; };
+        hydra = true;
         callTest = t: {
           ${system} = hydraJob t.test.driver;
         };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 36944b4bedce..bb606346bf5e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,4 +1,4 @@
-{ system, pkgs, callTest }:
+{ system, pkgs, callTest, hydra ? false }:
 # The return value of this function will be an attrset with arbitrary depth and
 # the `anything` returned by callTest at its test leafs.
 # The tests not supported by `system` will be replaced with `{}`, so that
@@ -29,10 +29,14 @@ let
 
   inherit
     (rec {
-      doRunTest = (import ../lib/testing-python.nix { inherit system pkgs; }).runTest;
+      doRunTest = (import ../lib/testing-python.nix { inherit system pkgs hydra; }).runTest;
       findTests = tree:
         if tree?recurseForDerivations && tree.recurseForDerivations
-        then mapAttrs (k: findTests) (builtins.removeAttrs tree ["recurseForDerivations"])
+        then
+          mapAttrs
+            (k: findTests)
+            (builtins.removeAttrs tree ["recurseForDerivations"])
+          // optionalAttrs (!hydra) { recurseForDerivations = true; }
         else callTest ({ test = tree; });
       runTest = arg: let r = doRunTest arg; in findTests r;
       runTestOn = systems: arg:
diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index 7a96f538d8d7..cfa051b8ac0d 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,9 +1,10 @@
 f: {
   system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; },
+  hydra ? false,
   ...
 } @ args:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
+with import ../lib/testing-python.nix { inherit system pkgs hydra; };
 
 makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)

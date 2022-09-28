From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests: Wire up hostPkgs
Date: Wed, 28 Sep 2022 13:47:24 +0000
Message-ID: <193336.patch.dc2894234859@nixpkgs.nixlore.dev>
In-Reply-To: <193336@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336/commits/dc289423485931c95e4f654815c047100e91fd25
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing-python.nix     |  4 +++-
 nixos/lib/testing/nodes.nix      |  9 +++++----
 nixos/lib/testing/pkgs.nix       |  2 +-
 nixos/tests/all-tests.nix        |  7 ++++---
 nixos/tests/make-test-python.nix |  3 ++-
 pkgs/top-level/all-packages.nix  | 29 ++++++++++++++++++++++++-----
 6 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index f63b6c78f6da..726b202e0027 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -1,5 +1,6 @@
 { system
 , pkgs ? import ../.. { inherit system config; }
+, hostPkgs ? pkgs
   # Use a minimal kernel?
 , minimal ? false
   # Ignored
@@ -25,7 +26,8 @@ rec {
 
   extraTestModule = {
     config = {
-      hostPkgs = pkgs;
+      _module.args.pkgs = pkgs;
+      inherit hostPkgs;
     };
   };
 
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 765af2878dfe..159306b98274 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -1,13 +1,10 @@
-testModuleArgs@{ config, lib, hostPkgs, nodes, ... }:
+testModuleArgs@{ config, lib, hostPkgs, pkgs, nodes, ... }:
 
 let
   inherit (lib) mkOption mkForce optional types mapAttrs mkDefault mdDoc;
 
-  system = hostPkgs.stdenv.hostPlatform.system;
-
   baseOS =
     import ../eval-config.nix {
-      inherit system;
       inherit (config.node) specialArgs;
       modules = [ config.defaults ];
       baseModules = (import ../../modules/module-list.nix) ++
@@ -17,10 +14,14 @@ let
           ({ config, ... }:
             {
               virtualisation.qemu.package = testModuleArgs.config.qemu.package;
+              virtualisation.host.pkgs = hostPkgs;
 
               # Ensure we do not use aliases. Ideally this is only set
               # when the test framework is used by Nixpkgs NixOS tests.
               nixpkgs.config.allowAliases = false;
+              nixpkgs = {
+                inherit (pkgs.stdenv) hostPlatform buildPlatform;
+              };
             })
           testModuleArgs.config.extraBaseModules
         ] ++ optional config.minimal ../../modules/testing/minimal-kernel.nix;
diff --git a/nixos/lib/testing/pkgs.nix b/nixos/lib/testing/pkgs.nix
index 22dd586868e3..3f3e2b29038f 100644
--- a/nixos/lib/testing/pkgs.nix
+++ b/nixos/lib/testing/pkgs.nix
@@ -2,7 +2,7 @@
 {
   config = {
     # default pkgs for use in VMs
-    _module.args.pkgs = hostPkgs;
+    _module.args.pkgs = lib.mkDefault hostPkgs;
 
     defaults = {
       # TODO: a module to set a shared pkgs, if options.nixpkgs.* is untouched by user (highestPrio) */
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8ec73cc05c86..a2fdcee02485 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1,5 +1,6 @@
 { system,
   pkgs,
+  hostPkgs ? pkgs,
 
   # Projects the test configuration into a the desired value; usually
   # the test runner: `config: config.test`.
@@ -28,10 +29,10 @@ let
         # in that file, which are then forwarded to the test definition
         # following the `import make-test-python.nix` expression
         # (if it is a function).
-        discoverTests (val { inherit system pkgs; })
+        discoverTests (val { inherit system pkgs hostPkgs; })
       else val;
   handleTest = path: args:
-    discoverTests (import path ({ inherit system pkgs; } // args));
+    discoverTests (lazyFunction (import path) ({ inherit system pkgs hostPkgs; } // args));
   handleTestOn = systems: path: args:
     if elem system systems then handleTest path args
     else {};
@@ -45,7 +46,7 @@ let
 
   inherit
     (rec {
-      doRunTest = arg: ((import ../lib/testing-python.nix { inherit system pkgs; }).evalTest {
+      doRunTest = arg: ((import ../lib/testing-python.nix { inherit system pkgs hostPkgs; }).evalTest {
         imports = [ arg ];
       }).config.result;
       findTests = tree:
diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index c3bbd6742372..e0787c34bbbc 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,10 +1,11 @@
 f: {
   system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; },
+  hostPkgs ? pkgs,
   ...
 } @ args:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
+with import ../lib/testing-python.nix { inherit system pkgs hostPkgs; };
 
 let testConfig = makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f);
 in testConfig.test   # For nix-build
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d629a1966cc..ce57b4f2dd1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -139,16 +139,35 @@ with pkgs;
   ### Push NixOS tests inside the fixed point
 
   # See also allTestsForSystem in nixos/release.nix
-  nixosTests = import ../../nixos/tests/all-tests.nix {
-    inherit pkgs;
-    system = stdenv.hostPlatform.system;
+  nixosTests = let
+    systemArgs =
+      if stdenv.hostPlatform.isLinux && (stdenv.buildPlatform.isLinux || stdenv.buildPlatform.isDarwin)
+      then {
+        hostPkgs = pkgs.buildPackages;
+        pkgs = pkgs;
+        system = stdenv.hostPlatform.system;
+      }
+      else if stdenv.hostPlatform.isDarwin && stdenv.buildPlatform.isDarwin
+      then
+        # In the context of a normal darwin compile, repurpose nixosTests as a
+        # non-cross build. This requires a "remote" builder such as a local
+        # Linux VM, but all VM hosting happens on darwin.
+        let linuxSystem = "${stdenv.buildPlatform.parsed.cpu.name}-linux";
+        in {
+          hostPkgs = pkgs;
+          pkgs = import ../.. { inherit config overlays; system = linuxSystem; };
+          system = linuxSystem;
+        }
+      else throw "Don't know how to configure NixOS for VM host ${stdenv.buildPlatform.system} and/or VM guest ${stdenv.hostPlatform.system} built on ${stdenv.buildPlatform.system}";
+  in
+  import ../../nixos/tests/all-tests.nix {
+    inherit (systemArgs) hostPkgs pkgs system;
     callTest = config: config.test;
   } // {
     # for typechecking of the scripts and evaluation of
     # the nodes, without running VMs.
     allDrivers = import ../../nixos/tests/all-tests.nix {
-      inherit pkgs;
-      system = stdenv.hostPlatform.system;
+      inherit (systemArgs) hostPkgs pkgs system;
       callTest = config: config.test.driver;
     };
   };

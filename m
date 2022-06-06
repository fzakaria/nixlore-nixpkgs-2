From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] nixos/lib/testing: Pull callTest in
Date: Mon, 06 Jun 2022 14:17:26 +0000
Message-ID: <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/1b39fb2f294af313947f668918c41da3e2c69002
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It makes more sense to let the modules guide the invocation of this
function rather than to produce a data structure and then consume it
immmediately.

Maybe the same should be done for exposeIntermediateAttrs. It'd turn
the two functions into a catamorphism that's integrated into the
modules.
---
 nixos/lib/testing/call-test.nix | 12 ------------
 nixos/lib/testing/default.nix   |  3 +--
 nixos/lib/testing/matrix.nix    |  2 +-
 nixos/tests/all-tests.nix       |  2 +-
 4 files changed, 3 insertions(+), 16 deletions(-)
 delete mode 100644 nixos/lib/testing/call-test.nix

diff --git a/nixos/lib/testing/call-test.nix b/nixos/lib/testing/call-test.nix
deleted file mode 100644
index 9abcea07455e..000000000000
--- a/nixos/lib/testing/call-test.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ config, lib, ... }:
-let
-  inherit (lib) mkOption types;
-in
-{
-  options = {
-    result = mkOption {
-      internal = true;
-      default = config;
-    };
-  };
-}
diff --git a/nixos/lib/testing/default.nix b/nixos/lib/testing/default.nix
index 7b676ed4591b..505e1078d573 100644
--- a/nixos/lib/testing/default.nix
+++ b/nixos/lib/testing/default.nix
@@ -2,10 +2,9 @@
 let
 
   evalTest = module: lib.evalModules { modules = testModules ++ [ module ]; };
-  runTest = module: (evalTest ({ config, ... }: { imports = [ module ]; result = config.test; })).config.result;
+  runTest = module: (evalTest ({ lib, config, ... }: { imports = [ module ]; })).config.result;
 
   testModules = [
-    ./call-test.nix
     ./driver.nix
     ./interactive.nix
     ./legacy.nix
diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
index a0e6a5b9693c..d0c34a4c708b 100644
--- a/nixos/lib/testing/matrix.nix
+++ b/nixos/lib/testing/matrix.nix
@@ -323,7 +323,7 @@ in
         nextDecision = (lib.head sortedEnable).name;
       in
       if sortedEnable == [ ]
-      then config
+      then config.callTest config
       else
         lib.recurseIntoAttrs
           (
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5e06035ba9fb..c9fd5311bf15 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -63,7 +63,7 @@ let
           // exposeIntermediateAttrs tree
         else callTest tree;
 
-      runTest = arg: let r = doRunTest arg; in findTests r;
+      runTest = arg: let r = doRunTest arg; in r;
       runTestOn = systems: arg:
         if elem system systems then runTest arg
         else {};

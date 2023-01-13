From: "tross" <tross@ezoic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos: pass lib from args
Date: Fri, 13 Jan 2023 19:26:31 +0000
Message-ID: <210568.patch.0bfcf8510192@nixpkgs.nixlore.dev>
In-Reply-To: <210568@nixpkgs.nixlore.dev>
References: <210568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210568/commits/0bfcf8510192974ea0a3ff2a6b34ff4ceb0342cf
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix                    |  1 +
 nixos/lib/testing-python.nix |  3 ++-
 nixos/release-combined.nix   | 11 +++++++----
 nixos/release-small.nix      | 12 +++++++-----
 nixos/release.nix            |  4 ++--
 nixos/tests/all-tests.nix    |  1 +
 6 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/flake.nix b/flake.nix
index ba57c9c62e55..5afd333c92fe 100644
--- a/flake.nix
+++ b/flake.nix
@@ -11,6 +11,7 @@
         nixosSystem = args:
           import ./nixos/lib/eval-config.nix (
             args // {
+              lib = args.lib or final;
               modules = args.modules ++ [{
                 system.nixos.versionSuffix =
                   ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
index 4904ad6e3591..2ea57c203edb 100644
--- a/nixos/lib/testing-python.nix
+++ b/nixos/lib/testing-python.nix
@@ -1,6 +1,7 @@
 args@
 { system
-, pkgs ? import ../.. { inherit system config; }
+, lib ? import ../../lib
+, pkgs ? import ../.. { inherit system config lib; }
   # Use a minimal kernel?
 , minimal ? false
   # Ignored
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 337b5192776f..6374dd2c1d99 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -2,7 +2,8 @@
 # and nixos-14.04). The channel is updated every time the ‘tested’ job
 # succeeds, and all other jobs have finished (they may fail).
 
-{ nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
+{ lib ? import ../lib
+, nixpkgs ? { outPath = lib.cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "aarch64-linux" "x86_64-linux" ]
 , limitedSupportedSystems ? [ "i686-linux" ]
@@ -12,7 +13,9 @@ let
 
   nixpkgsSrc = nixpkgs; # urgh
 
-  pkgs = import ./.. {};
+  pkgs = import ./.. {
+    inherit lib;
+  };
 
   removeMaintainers = set: if builtins.isAttrs set
     then if (set.type or "") == "derivation"
@@ -23,13 +26,13 @@ let
 in rec {
 
   nixos = removeMaintainers (import ./release.nix {
-    inherit stableBranch;
+    inherit stableBranch lib;
     supportedSystems = supportedSystems ++ limitedSupportedSystems;
     nixpkgs = nixpkgsSrc;
   });
 
   nixpkgs = builtins.removeAttrs (removeMaintainers (import ../pkgs/top-level/release.nix {
-    inherit supportedSystems;
+    inherit supportedSystems lib;
     nixpkgs = nixpkgsSrc;
   })) [ "unstable" ];
 
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index edd8a94b2221..3e9100e57a6d 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -2,7 +2,8 @@
 # small subset of Nixpkgs, mostly useful for servers that need fast
 # security updates.
 
-{ nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
+{ lib ? import ../lib
+, nixpkgs ? { outPath = lib.cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
 , stableBranch ? false
 , supportedSystems ? [ "aarch64-linux" "x86_64-linux" ] # no i686-linux
 }:
@@ -11,12 +12,13 @@ let
 
   nixpkgsSrc = nixpkgs; # urgh
 
-  pkgs = import ./.. { system = "x86_64-linux"; };
-
-  lib = pkgs.lib;
+  pkgs = import ./.. {
+    inherit lib;
+    system = "x86_64-linux";
+  };
 
   nixos' = import ./release.nix {
-    inherit stableBranch supportedSystems;
+    inherit stableBranch supportedSystems lib;
     nixpkgs = nixpkgsSrc;
   };
 
diff --git a/nixos/release.nix b/nixos/release.nix
index 175e756895a5..bbfffc8199d6 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -21,7 +21,7 @@ let
   allTestsForSystem = system:
     import ./tests/all-tests.nix {
       inherit system;
-      pkgs = import ./.. { inherit system; };
+      pkgs = import ./.. { inherit system lib; };
       callTest = config: {
         ${system} = hydraJob config.test;
       };
@@ -31,7 +31,7 @@ let
       allDrivers =
         import ./tests/all-tests.nix {
         inherit system;
-        pkgs = import ./.. { inherit system; };
+        pkgs = import ./.. { inherit system lib; };
         callTest = config: {
           ${system} = hydraJob config.driver;
         };
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 070c19eed92b..69f0d5a81b58 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -36,6 +36,7 @@ let
     if elem system systems then handleTest path args
     else {};
 
+  # TODO: make this overridable?
   nixosLib = import ../lib {
     # Experimental features need testing too, but there's no point in warning
     # about it, so we enable the feature flag.

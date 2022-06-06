From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] nixos/testing: Remove redundant attributes from release.nix (hydra)
Date: Mon, 06 Jun 2022 14:17:03 +0000
Message-ID: <176557.patch.80aa03d9e58a@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/80aa03d9e58ac90e76cac0aa0c3e50a524b6baed
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/matrix.nix     | 21 +++++++++++++++------
 nixos/tests/make-test-python.nix |  3 ++-
 2 files changed, 17 insertions(+), 7 deletions(-)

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
diff --git a/nixos/tests/make-test-python.nix b/nixos/tests/make-test-python.nix
index 28569f1d2955..7281b29b24f5 100644
--- a/nixos/tests/make-test-python.nix
+++ b/nixos/tests/make-test-python.nix
@@ -1,9 +1,10 @@
 f: {
   system ? builtins.currentSystem,
   pkgs ? import ../.. { inherit system; config = {}; overlays = []; },
+  hydra ? false,
   ...
 } @ args:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
+with import ../lib/testing-python.nix { inherit system pkgs hydra; };
 
 makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)

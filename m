From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] [(renamed flakeModule flakeModules.default) (added (flakeModule allPkgsPerSystem))]
Date: Mon, 20 Mar 2023 09:01:45 +0000
Message-ID: <222155.patch.c2958138383c@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/c2958138383c1de063ad26cf871fbb80df41087b
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix       |  2 +-
 flakeModule.nix | 26 ++++++++++++++++++++------
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/flake.nix b/flake.nix
index e84ab1c06719..f369674a072d 100644
--- a/flake.nix
+++ b/flake.nix
@@ -59,6 +59,6 @@
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
       };
 
-      flakeModule = import ./flakeModule.nix;
+      flakeModules.default = import ./flakeModule.nix;
     };
 }
diff --git a/flakeModule.nix b/flakeModule.nix
index 1f129774d8b4..f26c02c3eb25 100644
--- a/flakeModule.nix
+++ b/flakeModule.nix
@@ -1,4 +1,4 @@
-{ lib, config, system, ... }:
+{ lib, config, ... }:
 let
   inherit (lib) mkOption types;
 
@@ -22,6 +22,13 @@ let
       lib.composeManyExtensions overlays;
   };
 
+  mkPkgsFromSystemType = types.mkOptionType {
+    name = "mkPkgsfromsystem";
+    description = "";
+    descriptionClass = "noun";
+    check = lib.isFunction;
+  };
+
   nixpkgsSubmodule = with types; submodule {
     options = {
       overlays = mkOption {
@@ -30,11 +37,18 @@ let
         default = [ ];
       };
 
-      output = mkOption {
-        type = listOf nixpkgsOverlaySubmodule;
-        description = "Output pkgs from nixpkgs' flake module";
-        default = import ./.
-          { inherit system; inherit (config.nixpkgs) overlays; };
+      mkPkgsFromSystem = mkOption {
+        type = mkPkgsFromSystemType;
+        description = "Returns `pkgs` from `system";
+        internal = true;
+        default = system: import ./. { inherit system; inherit (config.nixpkgs) overlays; };
+      };
+
+      allPkgsPerSystem = mkOption {
+        type = types.lazyAttrsOf types.unspecified;
+        description = "Attribute set of `pkgs` named by `system`";
+        internal = true;
+        default = genAttrs lib.systems.parsedPlatform config.nixpkgs.mkPkgsFromSystem;
       };
     };
   };

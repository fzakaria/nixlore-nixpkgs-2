From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] [(renamed nixpkgsOverlayType) (added mkPkgsFromArgs)]
Date: Mon, 20 Mar 2023 09:01:48 +0000
Message-ID: <222155.patch.7028c3656e8e@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/7028c3656e8eacf9a5105027156e2111ad4a6e2e
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flakeModule.nix | 35 ++++++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 9 deletions(-)

diff --git a/flakeModule.nix b/flakeModule.nix
index 07bf46fe4596..1d2854bc83a2 100644
--- a/flakeModule.nix
+++ b/flakeModule.nix
@@ -2,7 +2,7 @@
 let
   inherit (lib) mkOption types;
 
-  nixpkgsOverlaySubmodule = types.mkOptionType {
+  nixpkgsOverlayType = types.mkOptionType {
     name = "nixpkgsOverlay";
     description = "A nixpkgs overlay function";
     descriptionClass = "noun";
@@ -24,33 +24,50 @@ let
       lib.composeManyExtensions overlays;
   };
 
-  mkPkgsFromSystemType = types.mkOptionType {
-    name = "mkPkgsfromsystem";
-    description = "";
+  mkPkgsFromArgsType = types.mkOptionType {
+    name = "mkPkgsFromArgs";
+    description = "A function that returns `pkgs` from a set of arguments";
     descriptionClass = "noun";
     check = lib.isFunction;
   };
 
+  pkgsType = types.mkOptionType {
+    name = "nixpkgs";
+    description = "An evaluation of Nixpkgs; the top level attribute set of packages";
+    check = builtins.isAttrs;
+  };
+
   nixpkgsSubmodule = with types; submodule {
     options = {
       overlays = mkOption {
-        type = listOf nixpkgsOverlaySubmodule;
+        type = listOf nixpkgsOverlayType;
         description = "Nixpkgs overlays";
         default = [ ];
       };
 
-      mkPkgsFromSystem = mkOption {
-        type = mkPkgsFromSystemType;
+      mkPkgsFromArgs = mkOption {
+        type = mkPkgsFromArgsType;
         description = "Returns `pkgs` from `system";
         internal = true;
-        default = system: import ./. { inherit system; inherit (config.nixpkgs) overlays; };
+        default = args@{ system, overlays ? config.nixpkgs.overlays, ... }:
+          import ./. args;
       };
 
       allPkgsPerSystem = mkOption {
         type = types.lazyAttrsOf types.unspecified;
         description = "Attribute set of `pkgs` named by `system`";
         internal = true;
-        default = lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
+        default =
+          let
+            mkPkgsFromSystem = system: mkPkgsFromArgs { inherit system; };
+          in
+          lib.genAttrs lib.systems.flakeExposed config.nixpkgs.mkPkgsFromSystem;
+      };
+
+      # TODO: develop or eliminate
+      pkgs = mkOption {
+        internal = true;
+        type = pkgsType;
       };
     };
   };

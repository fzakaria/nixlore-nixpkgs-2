From: "LiGoldragon" <LiGoldragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] (developped flakeModule [smallFixes (removed (dependencyOn flake-parts)) (addedOption `nixpkgs.output`)])
Date: Mon, 20 Mar 2023 09:01:44 +0000
Message-ID: <222155.patch.75c31d0afbab@nixpkgs.nixlore.dev>
In-Reply-To: <222155@nixpkgs.nixlore.dev>
References: <222155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222155/commits/75c31d0afbab18f0755296d0de7612a21862cb3c
X-GitHub-Login: LiGoldragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flakeModule.nix | 35 ++++++++++++++---------------------
 1 file changed, 14 insertions(+), 21 deletions(-)

diff --git a/flakeModule.nix b/flakeModule.nix
index 2fafb1260049..1f129774d8b4 100644
--- a/flakeModule.nix
+++ b/flakeModule.nix
@@ -1,13 +1,11 @@
 { lib, config, system, ... }:
 let
   inherit (lib) mkOption types;
-  nixpkgsOverlaySubmodule = lib.types.mkOptionType {
+
+  nixpkgsOverlaySubmodule = types.mkOptionType {
     name = "nixpkgsOverlay";
     description = "A nixpkgs overlay function";
     descriptionClass = "noun";
-    # NOTE: This check is not exhaustive, as there is no way
-    # to check that the function takes two arguments, and
-    # returns an attrset.
     check = lib.isFunction;
     merge = _loc: defs:
       let
@@ -23,15 +21,21 @@ let
       in
       lib.composeManyExtensions overlays;
   };
+
   nixpkgsSubmodule = with types; submodule {
     options = {
       overlays = mkOption {
         type = listOf nixpkgsOverlaySubmodule;
-        description = "Nixpkgs overlay";
-        default = self: super: { };
-        defaultText = lib.literalExpression "self: super: { }";
+        description = "Nixpkgs overlays";
+        default = [ ];
+      };
+
+      output = mkOption {
+        type = listOf nixpkgsOverlaySubmodule;
+        description = "Output pkgs from nixpkgs' flake module";
+        default = import ./.
+          { inherit system; inherit (config.nixpkgs) overlays; };
       };
-      output = mkOption { };
     };
   };
 
@@ -40,19 +44,8 @@ in
   options = {
     nixpkgs = lib.mkOption {
       type = nixpkgsSubmodule;
-      description = ''
-        Configuration of nixpkgs
-      '';
-      default.overlays = [ ];
-    };
-  };
-
-  config = {
-    perSystem = { lib, ... }: {
-      config = {
-        _module.args.pkgs = import ./.
-          { inherit system; inherit (config.nixpkgs) overlays; };
-      };
+      description = "Configuration of nixpkgs";
+      default = { };
     };
   };
 }

From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: do not override extraLibraries in default package
Date: Wed, 22 Mar 2023 23:40:40 +0000
Message-ID: <222624.patch.f573f08fb450@nixpkgs.nixlore.dev>
In-Reply-To: <222624@nixpkgs.nixlore.dev>
References: <222624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222624/commits/f573f08fb45029eed528f5b876422b4e325d1ccd
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 98269f6250db..0fc8f39dce81 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -9,20 +9,26 @@ in {
     enable = mkEnableOption (lib.mdDoc "steam");
 
     package = mkOption {
-      type        = types.package;
-      default     = pkgs.steam.override {
-        extraLibraries = pkgs: with config.hardware.opengl;
-          if pkgs.stdenv.hostPlatform.is64bit
-          then [ package ] ++ extraPackages
-          else [ package32 ] ++ extraPackages32;
-      };
+      type = types.package;
+      default = pkgs.steam.override ({ extraLibraries ? pkgs': [], ... }: {
+        extraLibraries = pkgs': (extraLibraries pkgs') ++ (
+          with config.hardware.opengl;
+          if pkgs'.stdenv.hostPlatform.is64bit then
+            [ package ] ++ extraPackages
+          else
+            [ package32 ] ++ extraPackages32
+        );
+      });
       defaultText = literalExpression ''
-        pkgs.steam.override {
-          extraLibraries = pkgs: with config.hardware.opengl;
-            if pkgs.stdenv.hostPlatform.is64bit
-            then [ package ] ++ extraPackages
-            else [ package32 ] ++ extraPackages32;
-        }
+        pkgs.steam.override ({ extraLibraries ? pkgs': [], ... }: {
+          extraLibraries = pkgs': (extraLibraries pkgs') ++ (
+            with config.hardware.opengl;
+            if pkgs'.stdenv.hostPlatform.is64bit then
+              [ package ] ++ extraPackages
+            else
+              [ package32 ] ++ extraPackages32
+          );
+        })
       '';
       description = lib.mdDoc ''
         steam package to use.

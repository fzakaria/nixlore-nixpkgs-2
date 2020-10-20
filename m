From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/neovim: don't set $EDITOR directly
Date: Tue, 20 Oct 2020 08:07:44 +0000
Message-ID: <101127.patch.d4aac0c3f27f@nixpkgs.nixlore.dev>
In-Reply-To: <101127@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127/commits/d4aac0c3f27f7a971e93852e42fca5e40f14c685
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes duplication of functionality provided by
users.defaults.editor, and sets that instead. It also makes
defaultEditor actually do something, since it wasn't previously used.
---
 nixos/modules/programs/neovim.nix | 22 ++++------------------
 1 file changed, 4 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 0a1a2ac2b752..396f267285e5 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -22,14 +22,12 @@ let
 
 in {
   options.programs.neovim = {
-    enable = mkEnableOption "Neovim";
-
     defaultEditor = mkOption {
       type = types.bool;
       default = false;
       description = ''
-        When enabled, installs neovim and configures neovim to be the default editor
-        using the EDITOR environment variable.
+        When enabled, configures neovim to be the default editor
+        using <option>users.defaults.editor</option>.
       '';
     };
 
@@ -84,13 +82,6 @@ in {
       description = "The package to use for the neovim binary.";
     };
 
-    finalPackage = mkOption {
-      type = types.package;
-      visible = false;
-      readOnly = true;
-      description = "Resulting customized neovim package.";
-    };
-
     runtime = mkOption {
       default = {};
       example = literalExample ''
@@ -146,13 +137,8 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
-    environment.systemPackages = [
-      cfg.finalPackage
-    ];
-    environment.variables = { EDITOR = mkOverride 900 "nvim"; };
-
-    programs.neovim.finalPackage = pkgs.wrapNeovim cfg.package {
+  config = mkIf cfg.defaultEditor {
+    users.defaults.editor = pkgs.wrapNeovim cfg.package {
       inherit (cfg) viAlias vimAlias;
       configure = cfg.configure // {
 

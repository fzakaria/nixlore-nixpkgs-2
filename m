From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] those who package further
Date: Fri, 09 Jun 2023 16:32:55 +0000
Message-ID: <236877.patch.c8acd2f45e5c@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877/commits/c8acd2f45e5ce20d4b62a85fae3017b0c95ede6a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/baserow.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/baserow.nix b/nixos/modules/services/web-apps/baserow.nix
index 9fbb904f7223..9b4ea36c2a68 100644
--- a/nixos/modules/services/web-apps/baserow.nix
+++ b/nixos/modules/services/web-apps/baserow.nix
@@ -1,7 +1,7 @@
 { lib, pkgs, config, ... }:
 # TODO: OTEL stuff
 let
-  inherit (lib) mkIf mkOption mkEnableOption mkPackageOptionMD mkDefault mdDoc;
+  inherit (lib) mkIf mkOption mkEnableOption mkPackageOptionMD mkDefault mdDoc concatStringsSep mapAttrsToList;
   cfg = config.services.baserow;
   penv = cfg.package.python.buildEnv.override {
     extraLibs = [
@@ -13,10 +13,14 @@ let
   defaultEnvironment = cfg.environment // {
     PYTHONPATH = pythonPath;
   };
+  environmentAsFile = pkgs.writeText "baserow-environment" (concatStringsSep "\n"
+    (mapAttrsToList (key: value: "${key}=\"${toString value}\"")));
   # TODO: handle env file and secrets.
   baserowManageScript = pkgs.writeShellScriptBin "baserow-manage" ''
     set -a
     export PYTHONPATH=${cfg.package.pythonPath}
+    source ${cfg.secretFile}
+    source ${environmentAsFile}
     sudo=exec
     if [[ "$USER" != baserow ]]; then
       sudo='exec /run/wrappers/bin/sudo -u baserow --preserve-env'
@@ -132,7 +136,7 @@ in
           };
 
           preStart = ''
-            ln -sf ${ui}/.nuxt /var/lib/baserow/.nuxt
+            ln -sf ${ui}/.nuxt /var/lib/baserow/
           '';
 
           serviceConfig = defaultServiceConfig // {

From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] those who package further
Date: Sat, 11 Feb 2023 19:26:03 +0000
Message-ID: <215865.patch.eab39ed22fc4@nixpkgs.nixlore.dev>
In-Reply-To: <215865@nixpkgs.nixlore.dev>
References: <215865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215865/commits/eab39ed22fc4fc528e8c8e40c0d877e46c780706
X-GitHub-Login: JulienMalka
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

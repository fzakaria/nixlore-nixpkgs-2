From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tempo: style fixes
Date: Sun, 19 Jun 2022 14:13:11 +0000
Message-ID: <178249.patch.80ca4578ad6a@nixpkgs.nixlore.dev>
In-Reply-To: <178249@nixpkgs.nixlore.dev>
References: <178249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178249/commits/80ca4578ad6ac3cf22dad416e0e9fe8bf0f588ff
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/tracing/tempo.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/tracing/tempo.nix b/nixos/modules/services/tracing/tempo.nix
index f1e2544e34eb..2af8a63572e6 100644
--- a/nixos/modules/services/tracing/tempo.nix
+++ b/nixos/modules/services/tracing/tempo.nix
@@ -1,7 +1,7 @@
 { config, lib, pkgs, ... }:
 
 let
-  inherit (lib) escapeShellArgs mkEnableOption mkIf mkOption types;
+  inherit (lib) mkEnableOption mkIf mkOption types;
 
   cfg = config.services.tempo;
 
@@ -10,8 +10,8 @@ in {
   options.services.tempo = {
     enable = mkEnableOption "Grafana Tempo";
 
-    configuration = mkOption {
-      type = (pkgs.formats.json {}).type;
+    settings = mkOption {
+      type = settingsFormat.type;
       default = {};
       description = ''
         Specify the configuration for Tempo in Nix.
@@ -33,12 +33,11 @@ in {
 
     assertions = [{
       assertion = (
-        (cfg.configuration == {} -> cfg.configFile != null) &&
-        (cfg.configFile != null -> cfg.configuration == {})
+        (cfg.settings == {}) != (cfg.configFile != null)
       );
       message  = ''
-        Please specify either
-        'services.tempo.configuration' or
+        Please specify a configuration for Tempo with either
+        'services.tempo.settings' or
         'services.tempo.configFile'.
       '';
     }];
@@ -49,7 +48,7 @@ in {
 
       serviceConfig = let
         conf = if cfg.configFile == null
-               then settingsFormat.generate "config.yaml" cfg.configuration
+               then settingsFormat.generate "config.yaml" cfg.settings
                else cfg.configFile;
       in
       {

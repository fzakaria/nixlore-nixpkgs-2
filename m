From: "Gabriel Fontes" <hi@m7.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/headscale: update options for 0.17.0
Date: Wed, 30 Nov 2022 01:22:08 +0000
Message-ID: <203694.patch.4c1954c8125f@nixpkgs.nixlore.dev>
In-Reply-To: <203694@nixpkgs.nixlore.dev>
References: <203694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203694/commits/4c1954c8125fed0a6a677bef5933da8a7006d02f
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- logLevel was removed in favor of settings.log.level (juanfont/headscale#768)
- a noisePrivateKey option was added as it is now a required setting for
  headscale to run. The legacy privateKey should be deprecated in the
  future. (juanfont/headscale#738)
---
 .../modules/services/networking/headscale.nix | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 0334c5a00bab..bc7a7a7325f8 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -82,7 +82,17 @@ in
         type = types.path;
         default = "${dataDir}/private.key";
         description = lib.mdDoc ''
-          Path to private key file, generated automatically if it does not exist.
+          Path to legacy TS2019 private key file, generated automatically if it
+          does not exist. Not used by headscale >= 0.17.0
+        '';
+      };
+
+      noisePrivateKeyFile = mkOption {
+        type = types.path;
+        default = "${dataDir}/noise_private.key";
+        description = lib.mdDoc ''
+          Path to noise TS2021 private key file, generated automatically if it
+          does not exist. Only used by headscale >= 0.17.0
         '';
       };
 
@@ -188,15 +198,6 @@ in
         };
       };
 
-      logLevel = mkOption {
-        type = types.str;
-        default = "info";
-        description = lib.mdDoc ''
-          headscale log level.
-        '';
-        example = "debug";
-      };
-
       dns = {
         nameservers = mkOption {
           type = types.listOf types.str;
@@ -345,6 +346,11 @@ in
     };
 
   };
+
+  imports = [
+    (mkRenamedOptionModule [ "services" "headscale" "logLevel" ] [ "services" "headscale" "settings" "log" "level" ])
+  ];
+
   config = mkIf cfg.enable {
 
     services.headscale.settings = {
@@ -352,6 +358,7 @@ in
       listen_addr = mkDefault "${cfg.address}:${toString cfg.port}";
 
       private_key_path = mkDefault cfg.privateKeyFile;
+      noise.private_key_path = mkDefault cfg.noisePrivateKeyFile;
 
       derp = {
         urls = mkDefault cfg.derp.urls;
@@ -369,8 +376,6 @@ in
       db_type = mkDefault cfg.database.type;
       db_path = mkDefault cfg.database.path;
 
-      log_level = mkDefault cfg.logLevel;
-
       dns_config = {
         nameservers = mkDefault cfg.dns.nameservers;
         domains = mkDefault cfg.dns.domains;

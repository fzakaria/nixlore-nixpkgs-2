From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/telegraf: allow multiple env files
Date: Tue, 15 Sep 2020 06:16:20 +0000
Message-ID: <98025.patch.7534d92648cc@nixpkgs.nixlore.dev>
In-Reply-To: <98025@nixpkgs.nixlore.dev>
References: <98025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98025/commits/7534d92648cc4a7c708718e72c21b9483aca385d
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/telegraf.nix | 12 ++++++------
 nixos/tests/telegraf.nix                       |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/telegraf.nix b/nixos/modules/services/monitoring/telegraf.nix
index 12a360e7229a..1fc17ec72daf 100644
--- a/nixos/modules/services/monitoring/telegraf.nix
+++ b/nixos/modules/services/monitoring/telegraf.nix
@@ -20,9 +20,9 @@ in {
         type = types.package;
       };
 
-      environmentFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
+      environmentFiles = mkOption {
+        type = types.nullOr (types.listOf types.path);
+        default = [];
         example = "/run/keys/telegraf.env";
         description = ''
           File to load as environment file. Environment variables
@@ -59,7 +59,7 @@ in {
   ###### implementation
   config = mkIf config.services.telegraf.enable {
     systemd.services.telegraf = let
-      finalConfigFile = if config.services.telegraf.environmentFile == null
+      finalConfigFile = if config.services.telegraf.environmentFiles == []
                         then configFile
                         else "/var/run/telegraf/config.toml";
     in {
@@ -67,8 +67,8 @@ in {
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
       serviceConfig = {
-        EnvironmentFile = config.services.telegraf.environmentFile;
-        ExecStartPre = lib.optional (config.services.telegraf.environmentFile != null)
+        EnvironmentFile = config.services.telegraf.environmentFiles;
+        ExecStartPre = lib.optional (config.services.telegraf.environmentFiles != [])
           (pkgs.writeShellScript "pre-start" ''
             umask 077
             ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /var/run/telegraf/config.toml
diff --git a/nixos/tests/telegraf.nix b/nixos/tests/telegraf.nix
index 483a5ae7e540..938bbd518b5a 100644
--- a/nixos/tests/telegraf.nix
+++ b/nixos/tests/telegraf.nix
@@ -6,9 +6,9 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
   machine = { ... }: {
     services.telegraf.enable = true;
-    services.telegraf.environmentFile = pkgs.writeText "secrets" ''
+    services.telegraf.environmentFiles = [pkgs.writeText "secrets" ''
       SECRET=example
-    '';
+    ''];
     services.telegraf.extraConfig = {
       agent.interval = "1s";
       agent.flush_interval = "1s";

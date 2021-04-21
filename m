From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/sozu: provide a static path to the config file
Date: Wed, 21 Apr 2021 00:33:46 +0000
Message-ID: <120010.patch.dc5473103781@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/dc5473103781fd58b671f8b097a81c186e62be36
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sozu.nix | 25 ++++++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index 105eb56e3e5c..6f36549be170 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -8,11 +8,6 @@ let
 
   globalSettings = format.generate "global.toml" cfg.global;
   optionalSettings = format.generate "optional.toml" cfg.optional;
-  configFile = pkgs.writeText "config.toml" ''
-    ${fileContents globalSettings}
-
-    ${fileContents optionalSettings}
-  '';
 in
 {
   options.services.sozu = {
@@ -24,6 +19,19 @@ in
       description = "Sozu package to use.";
     };
 
+    configFile = mkOption {
+      type = types.either types.str types.path;
+      default = pkgs.writeText "config.toml" ''
+        ${fileContents globalSettings}
+
+        ${fileContents optionalSettings}
+      '';
+      description = ''
+        Override the configuration file used by Sozu.
+        By default, NixOS generates on automatically.
+      '';
+    };
+
     global = mkOption {
       default = {};
       description = ''
@@ -429,6 +437,8 @@ in
   config = mkIf
     cfg.enable
     {
+      environment.etc."sozu/config.toml".source = cfg.configFile;
+
       environment.systemPackages = with pkgs; [
         cfg.package
       ];
@@ -445,11 +455,12 @@ in
         after = [ "network.target" ];
         wants = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+        restartTriggers = [ cfg.configFile ];
 
         serviceConfig = {
           PIDFile = "/run/sozu/sozu.pid";
-          ExecStart = "${cfg.package}/bin/sozu start --config ${configFile}";
-          ExecReload = "${cfg.package}/bin/sozuctl --config ${configFile} reload";
+          ExecStart = "${cfg.package}/bin/sozu start --config /etc/sozu/config.toml";
+          ExecReload = "${cfg.package}/bin/sozuctl --config /etc/sozu/config.toml reload";
           Restart = "on-failure";
           User = "sozu";
           Group = "sozu";

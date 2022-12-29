From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flexget: make it RFC42 compliant
Date: Thu, 29 Dec 2022 06:44:32 +0000
Message-ID: <208199.patch.c851fc335a45@nixpkgs.nixlore.dev>
In-Reply-To: <208199@nixpkgs.nixlore.dev>
References: <208199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208199/commits/c851fc335a45a6ed2586bd65fc1c9c72c739f76e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/flexget.nix | 116 ++++++++++++---------
 1 file changed, 66 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/services/torrent/flexget.nix b/nixos/modules/services/torrent/flexget.nix
index 2a9ffac18d9b..aed315d4e7b5 100644
--- a/nixos/modules/services/torrent/flexget.nix
+++ b/nixos/modules/services/torrent/flexget.nix
@@ -1,59 +1,74 @@
 { config, lib, pkgs, ... }:
 
-with lib;
-
 let
   cfg = config.services.flexget;
-  pkg = pkgs.flexget;
-  ymlFile = pkgs.writeText "flexget.yml" ''
-    ${cfg.config}
+  pkg = lib.getBin pkgs.flexget;
+  fmt = pkgs.formats.yaml { };
 
-    ${optionalString cfg.systemScheduler "schedules: no"}
-'';
-  configFile = "${toString cfg.homeDir}/flexget.yml";
-in {
-  options = {
-    services.flexget = {
-      enable = mkEnableOption (lib.mdDoc "Run FlexGet Daemon");
+  fileName = "flexget.yml";
+  configFile =
+    let
+      t = fmt.generate "flexget-unchecked.yml"
+        # use // instead of recursiveUpdate as we *want* to override schedules fully
+        (cfg.settings // optionalAttrs (cfg.systemScheduler) { schedules = false; });
+    in
+    pkgs.runCommandLocal
+      fileName
+      { buildInputs = [ pkg ]; }
+      ''
+        install -Dm644 ${t} $out
+        flexget -L DEBUG -c $out check
+      '';
 
-      user = mkOption {
-        default = "deluge";
-        example = "some_user";
-        type = types.str;
-        description = lib.mdDoc "The user under which to run flexget.";
-      };
+  inherit (lib)
+    optionalAttrs replaceStrings
+    mkRemovedOptionModule mkEnableOption mkOption mkIf types;
 
-      homeDir = mkOption {
-        default = "/var/lib/deluge";
-        example = "/home/flexget";
-        type = types.path;
-        description = lib.mdDoc "Where files live.";
-      };
+in
+{
+  imports = [
+    (mkRemovedOptionModule [ "services" "flexget" "config" ] "Use services.flexget.settings instead")
+  ];
 
-      interval = mkOption {
-        default = "10m";
-        example = "1h";
-        type = types.str;
-        description = lib.mdDoc "When to perform a {command}`flexget` run. See {command}`man 7 systemd.time` for the format.";
-      };
+  options.services.flexget = {
+    enable = mkEnableOption (lib.mdDoc "Run FlexGet Daemon");
 
-      systemScheduler = mkOption {
-        default = true;
-        example = false;
-        type = types.bool;
-        description = lib.mdDoc "When true, execute the runs via the flexget-runner.timer. If false, you have to specify the settings yourself in the YML file.";
-      };
+    user = mkOption {
+      default = "deluge";
+      example = "some_user";
+      type = types.str;
+      description = lib.mdDoc "The user under which to run flexget.";
+    };
 
-      config = mkOption {
-        default = "";
-        type = types.lines;
-        description = lib.mdDoc "The YAML configuration for FlexGet.";
-      };
+    homeDir = mkOption {
+      default = "/var/lib/deluge";
+      example = "/home/flexget";
+      type = types.path;
+      description = lib.mdDoc "Where files live.";
+    };
+
+    interval = mkOption {
+      default = "10m";
+      example = "1h";
+      type = types.str;
+      description = lib.mdDoc "When to perform a {command}`flexget` run. See {command}`man 7 systemd.time` for the format.";
+    };
+
+    systemScheduler = mkOption {
+      default = true;
+      example = false;
+      type = types.bool;
+      description = lib.mdDoc "When true, execute the runs via the flexget-runner.timer. If false, you have to specify the settings yourself in the YML file.";
+    };
+
+    settings = mkOption {
+      default = { };
+      type = fmt.type;
+      description = lib.mdDoc "The configuration for FlexGet as an attribute set.";
     };
   };
 
   config = mkIf cfg.enable {
-
     environment.systemPackages = [ pkg ];
 
     systemd.services = {
@@ -63,13 +78,14 @@ in {
         serviceConfig = {
           User = cfg.user;
           Environment = "TZ=${config.time.timeZone}";
-          ExecStartPre = "${pkgs.coreutils}/bin/install -m644 ${ymlFile} ${configFile}";
-          ExecStart = "${pkg}/bin/flexget -c ${configFile} daemon start";
-          ExecStop = "${pkg}/bin/flexget -c ${configFile} daemon stop";
-          ExecReload = "${pkg}/bin/flexget -c ${configFile} daemon reload";
+          ExecStartPre = "${pkgs.coreutils}/bin/install -m644 ${configFile} ${cfg.homeDir}/${fileName}";
+          ExecStart = "${pkg}/bin/flexget -c ./${fileName} daemon start";
+          ExecStop = "${pkg}/bin/flexget -c ./${fileName} daemon stop";
+          ExecReload = "${pkg}/bin/flexget -c ./${fileName} daemon reload";
           Restart = "on-failure";
+          RestartSec = "2s";
           PrivateTmp = true;
-          WorkingDirectory = toString cfg.homeDir;
+          WorkingDirectory = cfg.homeDir;
         };
         wantedBy = [ "multi-user.target" ];
       };
@@ -80,9 +96,9 @@ in {
         wants = [ "flexget.service" ];
         serviceConfig = {
           User = cfg.user;
-          ExecStart = "${pkg}/bin/flexget -c ${configFile} execute";
+          ExecStart = "${pkg}/bin/flexget -c ./${fileName} execute";
           PrivateTmp = true;
-          WorkingDirectory = toString cfg.homeDir;
+          WorkingDirectory = cfg.homeDir;
         };
       };
     };
@@ -91,7 +107,7 @@ in {
       description = "Run FlexGet every ${cfg.interval}";
       wantedBy = [ "timers.target" ];
       timerConfig = {
-        OnBootSec = "5m";
+        OnBootSec = cfg.interval;
         OnUnitInactiveSec = cfg.interval;
         Unit = "flexget-runner.service";
       };

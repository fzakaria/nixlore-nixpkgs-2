From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/moodle-dl: init module
Date: Thu, 01 Apr 2021 04:59:15 +0000
Message-ID: <118192.patch.5f9367ff9e11@nixpkgs.nixlore.dev>
In-Reply-To: <118192@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192/commits/5f9367ff9e11c01d1f9871b9f01a6daaf6c2d19c
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/moodle-dl.nix | 74 +++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/modules/services/networking/moodle-dl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fa8d78c7d888..ceb4196ffac8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -710,6 +710,7 @@
   ./services/networking/miniupnpd.nix
   ./services/networking/mosquitto.nix
   ./services/networking/monero.nix
+  ./services/networking/moodle-dl.nix
   ./services/networking/morty.nix
   ./services/networking/miredo.nix
   ./services/networking/mstpd.nix
diff --git a/nixos/modules/services/networking/moodle-dl.nix b/nixos/modules/services/networking/moodle-dl.nix
new file mode 100644
index 000000000000..659d823941c3
--- /dev/null
+++ b/nixos/modules/services/networking/moodle-dl.nix
@@ -0,0 +1,74 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.moodle-dl;
+  json = pkgs.formats.json {};
+  moodle-dl-json = json.generate "moodle-dl.json" cfg.settings;
+  stateDirectoryDefault = "/var/lib/moodle-dl";
+in {
+  options = {
+    services.moodle-dl = {
+      enable = mkEnableOption "moodle-dl, a Moodle downloader";
+
+      settings = mkOption {
+        default = {};
+        type = json.type;
+        description = ''
+          Configuration for moodle-dl. For a full example, see
+          <link xlink:href="https://github.com/C0D3D3V/Moodle-Downloader-2/wiki/Config.json"/>.
+        '';
+      };
+
+      startAt = mkOption {
+        type = with types; either str (listOf str);
+        description = "When to run moodle-dl. See systemd.time(7) for the format.";
+      };
+
+      directory = mkOption {
+        default = stateDirectoryDefault;
+        type = types.path;
+        description = ''
+          The path moodle-dl should download course files to. If left
+          as the default value this directory will automatically be created before
+          moodle-dl runs, otherwise the sysadmin is responsible for ensuring
+          the directory exists with appropriate ownership and permissions.
+        '';
+      };
+
+      package = mkOption {
+        default = pkgs.moodle-dl;
+        type = types.package;
+        description = "The moodle-dl package to use.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    users.users.moodle-dl = {
+      isSystemUser = true;
+      home = cfg.directory;
+    };
+
+    users.groups.moodle-dl = {};
+
+    systemd.services.moodle-dl = {
+      description = "A Moodle downloader that downloads course content";
+      wants = [ "network-online.target" ];
+      serviceConfig = mkMerge [
+        {
+          Type = "oneshot";
+          User = config.users.users.moodle-dl.name;
+          Group = config.users.groups.moodle-dl.name;
+          WorkingDirectory = cfg.directory;
+          ExecStart = "${cfg.package}/bin/moodle-dl";
+          ExecStartPre = "${pkgs.coreutils}/bin/ln -sfn ${toString moodle-dl-json} ${cfg.directory}/config.json";
+        }
+        (mkIf (cfg.directory == stateDirectoryDefault) { StateDirectory = "moodle-dl"; })
+      ];
+      inherit (cfg) startAt;
+    };
+  };
+
+  meta.maintainers = [ maintainers.kmein ];
+}

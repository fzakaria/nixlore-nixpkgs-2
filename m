From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/frp-server: init
Date: Thu, 01 Jun 2023 16:26:37 +0000
Message-ID: <235419.patch.437ed5aa5967@nixpkgs.nixlore.dev>
In-Reply-To: <235419@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419/commits/437ed5aa596776f5f12f26d6611ab93290cb7e1a
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/frp-server.nix        | 84 +++++++++++++++++++
 3 files changed, 87 insertions(+)
 create mode 100644 nixos/modules/services/networking/frp-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index ea669a71e09c..da6977e2326e 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -12,6 +12,8 @@
 
 - [frp-client](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the internet. Available as [services.frp-client](#opt-services.frp-client.enable).
 
+- [frp-server](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the internet. Available as [services.frp-server](#opt-services.frp-server.enable).
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - [river](https://github.com/riverwm/river), A dynamic tiling wayland compositor. Available as [programs.river](#opt-programs.river.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 063286d746a5..26d38de07754 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -872,6 +872,7 @@
   ./services/networking/freenet.nix
   ./services/networking/freeradius.nix
   ./services/networking/frp-client.nix
+  ./services/networking/frp-server.nix
   ./services/networking/frr.nix
   ./services/networking/gateone.nix
   ./services/networking/gdomap.nix
diff --git a/nixos/modules/services/networking/frp-server.nix b/nixos/modules/services/networking/frp-server.nix
new file mode 100644
index 000000000000..4dc19fefea8e
--- /dev/null
+++ b/nixos/modules/services/networking/frp-server.nix
@@ -0,0 +1,84 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.frp-server;
+  settingsFormat = pkgs.formats.ini { };
+in
+{
+  options = {
+    services.frp-server = {
+      enable = mkEnableOption (lib.mdDoc "frp server configuration");
+
+      package = mkPackageOptionMD pkgs "frp" { };
+
+      settings = mkOption {
+        type = settingsFormat.type;
+        default = { };
+        description = lib.mdDoc ''
+          frp server configuration, for configuration options see the example on [github](https://github.com/fatedier/frp/blob/dev/conf/frps_full.ini)
+          note that you have to do the firewall configuration manually
+        '';
+        example = literalExpression ''
+          {
+            common = {
+              bind_port = 7000;
+            };
+          }
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      etc."frps.ini".source = settingsFormat.generate "frps.ini" cfg.settings;
+    };
+    systemd.services = {
+      frp-server = {
+        wants = [ "network.target" ];
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        description = "frp server";
+        serviceConfig = {
+          DynamicUser = true;
+          Type = "simple";
+          Restart = "on-failure";
+          RestartSec = 15;
+          ExecStart = "${cfg.package}/bin/frps -c /etc/frps.ini";
+          StateDirectoryMode = "0700";
+          UMask = "0007";
+          CapabilityBoundingSet = "";
+          NoNewPrivileges = true;
+          ProtectSystem = "strict";
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          PrivateMounts = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "~@clock @privileged @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @reboot @setuid @swap";
+          BindReadOnlyPaths = [
+            "-/etc/resolv.conf"
+            "-/etc/nsswitch.conf"
+            "-/etc/ssl/certs"
+            "-/etc/static/ssl/certs"
+            "-/etc/hosts"
+            "-/etc/localtime"
+          ];
+        };
+      };
+    };
+  };
+}

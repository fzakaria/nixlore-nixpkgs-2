From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/osmo-hlr: init
Date: Fri, 23 Jun 2023 20:28:12 +0000
Message-ID: <239456.patch.b95eb1b4ef82@nixpkgs.nixlore.dev>
In-Reply-To: <239456@nixpkgs.nixlore.dev>
References: <239456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239456/commits/b95eb1b4ef8214db083ff093ec90ab34a9d1ecc4
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/osmocom/osmo-hlr.nix  | 92 +++++++++++++++++++
 3 files changed, 95 insertions(+)
 create mode 100644 nixos/modules/services/networking/osmocom/osmo-hlr.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 563b3f28a502..c1443168882f 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -20,6 +20,8 @@
 
 - [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway. Available as [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable) services.
 
+- [osmo-hlr](https://osmocom.org/projects/osmo-hlr/wiki/OsmoHLR), is the Home Location Register for Osmocom. It stores subscriber IMSI, phone number and auth. Available as [services.osmo-hlr](#opt-services.osmo-hlr.enable)
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0cd74c28aaf7..c3344e144855 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -975,6 +975,7 @@
   ./services/networking/onedrive.nix
   ./services/networking/openconnect.nix
   ./services/networking/openvpn.nix
+  ./services/networking/osmocom/osmo-hlr.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pdns-recursor.nix
diff --git a/nixos/modules/services/networking/osmocom/osmo-hlr.nix b/nixos/modules/services/networking/osmocom/osmo-hlr.nix
new file mode 100644
index 000000000000..3b2c9de3d75f
--- /dev/null
+++ b/nixos/modules/services/networking/osmocom/osmo-hlr.nix
@@ -0,0 +1,92 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.osmo-hlr;
+in
+{
+  options = {
+    services.osmo-hlr = {
+      enable = lib.mkEnableOption (lib.mdDoc "OsmoHLR");
+      package = lib.mkPackageOptionMD pkgs "osmo-hlr" { };
+      flags = lib.mkOption {
+        default = [ ];
+        type = lib.types.listOf lib.types.str;
+        example = [ "--timestamp" ];
+        description = lib.mdDoc ''
+          Flags to append to the program call
+          '';
+      };
+      settings = lib.mkOption {
+        type = lib.types.lines;
+        default = { };
+        description = lib.mdDoc ''
+          osmo-hlr settings, for configuration options see the example on [osmocom.org](https://projects.osmocom.org/projects/osmo-hlr/repository/osmo-hlr/revisions/master/entry/doc/examples/osmo-hlr.cfg)
+        '';
+        example = lib.literalExpression ''
+          log stderr
+           logging filter all 1
+           logging color 1
+           logging print category 1
+           logging print category-hex 0
+           logging print level 1
+           logging print file basename last
+           logging print extended-timestamp 1
+           logging level main notice
+           logging level db notice
+           logging level auc notice
+           logging level ss notice
+           logging level linp error
+          line vty
+           bind 127.0.0.1
+          ctrl
+           bind 127.0.0.1
+          hlr
+           gsup
+            bind ip 127.0.0.1
+           ussd route prefix *#100# internal own-msisdn
+           ussd route prefix *#101# internal own-imsi
+        '';
+      };
+    };
+  };
+
+  config =
+    let flagsStr = lib.escapeShellArgs cfg.flags;
+    in lib.mkIf cfg.enable {
+      environment.etc."osmocom/osmo-hlr.cfg".source = pkgs.writeTextFile {
+        name = "osmo-hlr.cfg";
+        text = cfg.settings;
+      };
+      systemd.services = {
+        osmo-hlr = {
+          wants = [ "network.target" ];
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          description = "OsmoHLR";
+          documentation=[ "https://osmocom.org/projects/osmo-hlr/wiki/OsmoHLR" ];
+          serviceConfig = {
+            Type = "simple";
+            Restart = "on-failure";
+            RestartSec = 2;
+            DynamicUser = true;
+            StateDirectory="osmocom";
+            WorkingDirectory="%S/osmocom";
+            ExecStart = "${cfg.package}/bin/osmo-hlr -c /etc/osmocom/osmo-hlr.cfg ${flagsStr}";
+            NoNewPrivileges = true;
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            PrivateDevices = true;
+            PrivateUsers = true;
+            ProtectHostname = true;
+            ProtectClock = true;
+            ProtectKernelTunables = true;
+            ProtectKernelModules = true;
+            ProtectKernelLogs = true;
+            ProtectControlGroups = true;
+            RestrictAddressFamilies = [ "AF_INET AF_INET6" ];
+          };
+        };
+      };
+    };
+}

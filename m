From: "Janik H" <janik@aq0.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/osmo-msc: init
Date: Fri, 23 Jun 2023 20:28:13 +0000
Message-ID: <239456.patch.a0951b909b01@nixpkgs.nixlore.dev>
In-Reply-To: <239456@nixpkgs.nixlore.dev>
References: <239456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239456/commits/a0951b909b015acdbe741d4385a4d044f6266a66
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/osmocom/osmo-msc.nix  | 86 +++++++++++++++++++
 3 files changed, 89 insertions(+)
 create mode 100644 nixos/modules/services/networking/osmocom/osmo-msc.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index c1443168882f..2ac0e649b426 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -22,6 +22,8 @@
 
 - [osmo-hlr](https://osmocom.org/projects/osmo-hlr/wiki/OsmoHLR), is the Home Location Register for Osmocom. It stores subscriber IMSI, phone number and auth. Available as [services.osmo-hlr](#opt-services.osmo-hlr.enable)
 
+- [osmo-msc](https://osmocom.org/projects/osmomsc/wiki), is the Osmocom implementation of a Mobile Switching Center (MSC). Available as [services.osmo-msc](#opt-services.osmo-msc.enable)
+
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
 - `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c3344e144855..9c5cb3bec992 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -976,6 +976,7 @@
   ./services/networking/openconnect.nix
   ./services/networking/openvpn.nix
   ./services/networking/osmocom/osmo-hlr.nix
+  ./services/networking/osmocom/osmo-msc.nix
   ./services/networking/ostinato.nix
   ./services/networking/owamp.nix
   ./services/networking/pdns-recursor.nix
diff --git a/nixos/modules/services/networking/osmocom/osmo-msc.nix b/nixos/modules/services/networking/osmocom/osmo-msc.nix
new file mode 100644
index 000000000000..7d40fe8476aa
--- /dev/null
+++ b/nixos/modules/services/networking/osmocom/osmo-msc.nix
@@ -0,0 +1,86 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.osmo-msc;
+in
+{
+  options = {
+    services.osmo-msc = {
+      enable = lib.mkEnableOption (lib.mdDoc "OsmoMSC");
+      package = lib.mkPackageOptionMD pkgs "osmo-msc" { };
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
+          osmo-msc settings, for configuration options see the example on [osmocom.org](https://osmocom.org/projects/osmomsc/repository/osmo-msc/revisions/master/entry/doc/examples/osmo-msc/osmo-msc.cfg)
+        '';
+        example = lib.literalExpression ''
+          network
+           network country code 901
+           mobile network code 70
+          msc
+           mgw remote-ip 192.168.0.9
+           # For nano3G:
+           iu rab-assign-addr-enc x213
+
+          log stderr
+           logging filter all 1
+           logging print extended-timestamp 1
+           logging print category 1
+           logging print category-hex 0
+           logging print level 1
+           logging print file basename last
+           logging level set-all info
+        '';
+      };
+    };
+  };
+
+  config =
+    let flagsStr = lib.escapeShellArgs cfg.flags;
+    in lib.mkIf cfg.enable {
+      environment.etc."osmocom/osmo-msc.cfg".source = pkgs.writeTextFile {
+        name = "osmo-msc.cfg";
+        text = cfg.settings;
+      };
+      systemd.services = {
+        osmo-msc = {
+          wants = [ "network.target" ];
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          description = "OsmoMSC";
+          documentation=[ "https://osmocom.org/projects/osmo-msc/wiki/OsmoMSC" ];
+          serviceConfig = {
+            Type = "simple";
+            Restart = "on-failure";
+            RestartSec = 2;
+            DynamicUser = true;
+            StateDirectory="osmocom";
+            WorkingDirectory="%S/osmocom";
+            ExecStart = "${cfg.package}/bin/osmo-msc -c /etc/osmocom/osmo-msc.cfg ${flagsStr}";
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

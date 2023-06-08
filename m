From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dynamic-hostname: init a dynamic hostname oneshot service
Date: Thu, 08 Jun 2023 17:12:03 +0000
Message-ID: <236698.patch.24d1466e49f4@nixpkgs.nixlore.dev>
In-Reply-To: <236698@nixpkgs.nixlore.dev>
References: <236698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236698/commits/24d1466e49f4820d8bea08358f59d250dc5ca80f
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OEM's of devices will want the same nixos configuration flashed on
all their devices but these devices may have programatically generated
hostnames. Using `hostnamectl --transient` on boot will allow an OEM
to define their own dynamic hostname scheme. This is particularly useful
for IOT devices using NixOS.
---
 .../services/networking/dynamic-hostname.nix  | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 nixos/modules/services/networking/dynamic-hostname.nix

diff --git a/nixos/modules/services/networking/dynamic-hostname.nix b/nixos/modules/services/networking/dynamic-hostname.nix
new file mode 100644
index 000000000000..0a1f79693598
--- /dev/null
+++ b/nixos/modules/services/networking/dynamic-hostname.nix
@@ -0,0 +1,63 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.dynamichostnamed;
+in {
+  options.services.dynamichostnamed = {
+    enable = mkEnableOption "dynamichostnamed";
+    basename = mkOption {
+      description = "Base hostname.";
+      type = types.str;
+    };
+    uid_file = mkOption {
+      description = "File path of UID to append to hostname (optional).";
+      type = types.str;
+      default = "";
+    };
+    uid_raw = mkOption {
+      description = "Whether or not the UID file contents are raw bytes (default true).";
+      type = types.bool;
+      default = true;
+    };
+    uid_offset = mkOption {
+      description = "Character offset in UID to begin appending from (starting from 1).";
+      type = types.int;
+      default = 1;
+    };
+  };
+  config = mkIf cfg.enable {
+    networking.hostName = "";
+
+    systemd.services = {
+      dynamichostnamed = {
+        description = "Dynamic hostname changer.";
+        restartIfChanged = true;
+
+        # Use hostnamectl to change transient hostname, appending a UID
+        # to a base hostname.
+        script = ''
+          set -x
+          ${if cfg.uid_file == "" then ''
+            hostnamectl --transient hostname ${cfg.basename}
+          '' else ''
+            ${if cfg.uid_raw then ''
+              hostnamectl --transient hostname ${cfg.basename}-$(${pkgs.hexdump}/bin/hexdump -e '/1 "%02x"' ${cfg.uid_file} | cut -c${builtins.toString cfg.uid_offset}-)
+            '' else ''
+              hostnamectl --transient hostname ${cfg.basename}-$(cat ${cfg.uid_file} | cut -c${cfg.uid_offset}-)
+            ''}
+          ''}
+        '';
+
+        after = [ "systemd-hostnamed.service" ];
+        wants = [ "systemd-hostnamed.service" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          Type = "oneshot";
+          User = "root";
+          Restart = "no";
+        };
+      };
+    };
+  };
+}

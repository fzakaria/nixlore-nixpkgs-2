From: "Serge Bazanski" <q3k@q3k.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/evdevremapkeys: init
Date: Tue, 28 Jul 2020 18:59:31 +0000
Message-ID: <94100.patch.ccbe0a5ad6c7@nixpkgs.nixlore.dev>
In-Reply-To: <94100@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100/commits/ccbe0a5ad6c7db479529542f14e50af30d46a7b1
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/evdevremapkeys.nix      | 82 +++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 nixos/modules/services/hardware/evdevremapkeys.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 585cef9b42ec..9f0a48f666ab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -344,6 +344,7 @@
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
+  ./services/hardware/evdevremapkeys.nix
   ./services/hardware/fancontrol.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
new file mode 100644
index 000000000000..b3a64764e8c0
--- /dev/null
+++ b/nixos/modules/services/hardware/evdevremapkeys.nix
@@ -0,0 +1,82 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.evdevremapkeys;
+
+  fullConfig = {
+    devices = cfg.devices;
+  };
+
+  cfgFile = pkgs.writeText "config.yaml" (builtins.toJSON fullConfig);
+in {
+
+  options.services.evdevremapkeys = {
+
+    # Note: this corresponds to the YAML configuration that evdevremap keys
+    # expects.
+    devices = mkOption {
+      default = {};
+      description = "Input devices to remap using evdevremapkeys";
+      type = with types; listOf (submodule {
+        options = {
+
+          input_name = mkOption {
+            type = str;
+            description = ''
+              Name of device to be remapped (from `xinput list`).
+            '';
+          };
+
+          output_name = mkOption {
+            type = str;
+            description = ''
+              Name of virtual device that will output remapped events.
+            '';
+          };
+
+          remappings = mkOption {
+            type = attrsOf (listOf str);
+            description = ''
+              Attrset of inputted event name to list of events that will be
+              fired instead. The event names are standard Linux input event
+              names, for a list see include/uapi/linux/input-event-codes.h in
+              the Linux source tree.
+
+              For example:
+                remappings = {
+                  KEY_ESC = [
+                    "KEY_A"
+                    "KEY_B"
+                  ];
+                };
+              will remap the escape key to instead fire an A and B keypress
+              simultaneously when pressed.
+            '';
+          };
+        };
+      });
+    };
+
+  };
+
+  config = mkIf (cfg.devices != []) {
+
+    systemd.services.evdevremapkeys = {
+      description = "Remap Evdev Input";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${pkgs.evdevremapkeys}/bin/evdevremapkeys -f ${cfgFile}";
+        WorkingDirectory = "/tmp";
+        Restart = "always";
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+      };
+    };
+
+  };
+
+  meta.maintainers = with maintainers; [ maintainers.q3k ];
+}

From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/logiops: init
Date: Tue, 05 Apr 2022 19:04:59 +0000
Message-ID: <167388.patch.35fd7b08ab84@nixpkgs.nixlore.dev>
In-Reply-To: <167388@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388/commits/35fd7b08ab8432c1c506c569001154167e073285
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/logiops/default.nix | 73 ++++++++++++++++++++++
 nixos/modules/module-list.nix              |  1 +
 2 files changed, 74 insertions(+)
 create mode 100644 nixos/modules/hardware/logiops/default.nix

diff --git a/nixos/modules/hardware/logiops/default.nix b/nixos/modules/hardware/logiops/default.nix
new file mode 100644
index 000000000000..a4123c3b6e6b
--- /dev/null
+++ b/nixos/modules/hardware/logiops/default.nix
@@ -0,0 +1,73 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.logiops;
+  renderedConfig = (pkgs.formats.libconfig { }).generate "logid.cfg" cfg.settings;
+in
+{
+  options.services.logiops = {
+    enable = mkEnableOption (mdDoc "Logiops HID++ configuration");
+
+    package = mkPackageOption pkgs "logiops" { };
+
+    settings = mkOption {
+      type = (pkgs.formats.libconfig { }).type;
+      default = { };
+      example = {
+        devices = [{
+          name = "Wireless Mouse MX Master 3";
+
+          smartshift = {
+            on = true;
+            threshold = 20;
+          };
+
+          hiresscroll = {
+            hires = true;
+            invert = false;
+            target = false;
+          };
+
+          dpi = 1500;
+
+          buttons = [
+            {
+              cid = "0x53";
+              action = {
+                type = "Keypress";
+                keys = [ "KEY_FORWARD" ];
+              };
+            }
+            {
+              cid = "0x56";
+              action = {
+                type = "Keypress";
+                keys = [ "KEY_BACK" ];
+              };
+            }
+          ];
+        }];
+      };
+      description = mdDoc ''
+        Logid configuration. Refer to
+        [the `logiops` wiki](https://github.com/PixlOne/logiops/wiki/Configuration)
+        for details on supported values.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.udev.packages = [ pkgs.logitech-udev-rules ];
+    environment.etc."logid.cfg".source = renderedConfig;
+
+    systemd.packages = [ cfg.package ];
+    systemd.services.logid = {
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ renderedConfig ];
+    };
+  };
+
+  meta.maintainers = with maintainers; [ ckie ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3e814300f19f..41fcd9abfb43 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -73,6 +73,7 @@
   ./hardware/ksm.nix
   ./hardware/ledger.nix
   ./hardware/logitech.nix
+  ./hardware/logiops
   ./hardware/mcelog.nix
   ./hardware/network/ath-user-regd.nix
   ./hardware/network/b43.nix

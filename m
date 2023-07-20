From: "MinerSebas" <scherthan_sebastian@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/usb-modeswitch: Rename module from usbWwan
Date: Thu, 20 Jul 2023 20:45:34 +0000
Message-ID: <244572.patch.7c309898bcac@nixpkgs.nixlore.dev>
In-Reply-To: <244572@nixpkgs.nixlore.dev>
References: <244572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244572/commits/7c309898bcac42058a4e80e7f8bb69436cefb265
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/usb-modeswitch.nix | 46 +++++++++++++++++++++++
 nixos/modules/hardware/usb-wwan.nix       | 39 -------------------
 nixos/modules/module-list.nix             |  2 +-
 3 files changed, 47 insertions(+), 40 deletions(-)
 create mode 100644 nixos/modules/hardware/usb-modeswitch.nix
 delete mode 100644 nixos/modules/hardware/usb-wwan.nix

diff --git a/nixos/modules/hardware/usb-modeswitch.nix b/nixos/modules/hardware/usb-modeswitch.nix
new file mode 100644
index 000000000000..773891b0032f
--- /dev/null
+++ b/nixos/modules/hardware/usb-modeswitch.nix
@@ -0,0 +1,46 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  ###### interface
+
+  options = {
+
+    hardware.usb-modeswitch = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc ''
+          Enable this option to support certain USB WLAN and WWAN adapters.
+
+          These network adapters initial present themselves as Flash Drives containing their drivers.
+          This option enables automatic switching to the networking mode.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  imports = [
+    (mkRenamedOptionModule ["hardware" "usbWwan" ] ["hardware" "usb-modeswitch" ])
+  ];
+
+  config = mkIf config.hardware.usb-modeswitch.enable {
+    # Attaches device specific handlers.
+    services.udev.packages = with pkgs; [ usb-modeswitch-data ];
+
+    # Triggered by udev, usb-modeswitch creates systemd services via a
+    # template unit in the usb-modeswitch package.
+    systemd.packages = with pkgs; [ usb-modeswitch ];
+
+    # The systemd service requires the usb-modeswitch-data. The
+    # usb-modeswitch package intends to discover this via the
+    # filesystem at /usr/share/usb_modeswitch, and merge it with user
+    # configuration in /etc/usb_modeswitch.d. Configuring the correct
+    # path in the package is difficult, as it would cause a cyclic
+    # dependency.
+    environment.etc."usb_modeswitch.d".source = "${pkgs.usb-modeswitch-data}/share/usb_modeswitch";
+  };
+}
diff --git a/nixos/modules/hardware/usb-wwan.nix b/nixos/modules/hardware/usb-wwan.nix
deleted file mode 100644
index 69673872cf9b..000000000000
--- a/nixos/modules/hardware/usb-wwan.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-{
-  ###### interface
-
-  options = {
-
-    hardware.usbWwan = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = lib.mdDoc ''
-          Enable this option to support USB WWAN adapters.
-        '';
-      };
-    };
-  };
-
-  ###### implementation
-
-  config = mkIf config.hardware.usbWwan.enable {
-    # Attaches device specific handlers.
-    services.udev.packages = with pkgs; [ usb-modeswitch-data ];
-
-    # Triggered by udev, usb-modeswitch creates systemd services via a
-    # template unit in the usb-modeswitch package.
-    systemd.packages = with pkgs; [ usb-modeswitch ];
-
-    # The systemd service requires the usb-modeswitch-data. The
-    # usb-modeswitch package intends to discover this via the
-    # filesystem at /usr/share/usb_modeswitch, and merge it with user
-    # configuration in /etc/usb_modeswitch.d. Configuring the correct
-    # path in the package is difficult, as it would cause a cyclic
-    # dependency.
-    environment.etc."usb_modeswitch.d".source = "${pkgs.usb-modeswitch-data}/share/usb_modeswitch";
-  };
-}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5510944b2152..95d689fa156b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -93,8 +93,8 @@
   ./hardware/tuxedo-keyboard.nix
   ./hardware/ubertooth.nix
   ./hardware/uinput.nix
+  ./hardware/usb-modeswitch.nix
   ./hardware/usb-storage.nix
-  ./hardware/usb-wwan.nix
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/bumblebee.nix
   ./hardware/video/capture/mwprocapture.nix

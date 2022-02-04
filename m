From: "Ivan Jager" <aij+git@mrph.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/hardware/hackrf: new module
Date: Fri, 04 Feb 2022 09:37:21 +0000
Message-ID: <158097.patch.3421f0932338@nixpkgs.nixlore.dev>
In-Reply-To: <158097@nixpkgs.nixlore.dev>
References: <158097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158097/commits/3421f093233816c32eaa8974ace519170d9baf49
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very this module to enable the
hackrf udev rules and ensure the "plugdev"
group they use exists.

(cherry picked from commit ca0fbf9739e0b214b7e3f74c1bdfa4d258b827ba)
---
 nixos/modules/hardware/hackrf.nix | 23 +++++++++++++++++++++++
 nixos/modules/module-list.nix     |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/hardware/hackrf.nix

diff --git a/nixos/modules/hardware/hackrf.nix b/nixos/modules/hardware/hackrf.nix
new file mode 100644
index 000000000000..7f03b765bbda
--- /dev/null
+++ b/nixos/modules/hardware/hackrf.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.hardware.hackrf;
+
+in
+{
+  options.hardware.hackrf = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Enables hackrf udev rules and ensures 'plugdev' group exists.
+        This is a prerequisite to using HackRF devices without being root, since HackRF USB descriptors will be owned by plugdev through udev.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.udev.packages = [ pkgs.hackrf ];
+    users.groups.plugdev = { };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c397271e2f3e..d04243173cfb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -51,6 +51,7 @@
   ./hardware/gkraken.nix
   ./hardware/flirc.nix
   ./hardware/i2c.nix
+  ./hardware/hackrf.nix
   ./hardware/sensor/hddtemp.nix
   ./hardware/sensor/iio.nix
   ./hardware/keyboard/teck.nix

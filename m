From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iio-sensor-proxy: new service
Date: Thu, 22 Jul 2021 14:47:44 +0000
Message-ID: <131094.patch.87bb80e20e10@nixpkgs.nixlore.dev>
In-Reply-To: <131094@nixpkgs.nixlore.dev>
References: <131094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131094/commits/87bb80e20e1007a0e8b2513eed65d6fca0e7886f
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                   |  1 +
 .../services/hardware/iio-sensor-proxy.nix      | 17 +++++++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 nixos/modules/services/hardware/iio-sensor-proxy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4d1700ed99af..3ba67b3c6fa5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -392,6 +392,7 @@
   ./services/hardware/fancontrol.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
+  ./services/hardware/iio-sensor-proxy.nix
   ./services/hardware/illum.nix
   ./services/hardware/interception-tools.nix
   ./services/hardware/irqbalance.nix
diff --git a/nixos/modules/services/hardware/iio-sensor-proxy.nix b/nixos/modules/services/hardware/iio-sensor-proxy.nix
new file mode 100644
index 000000000000..eadf8fc6e182
--- /dev/null
+++ b/nixos/modules/services/hardware/iio-sensor-proxy.nix
@@ -0,0 +1,17 @@
+{ config, lib, pkgs, ... }:
+
+let
+  cfg = config.services.iio-sensor-proxy;
+in {
+  options = {
+    services.iio-sensor-proxy = {
+      enable = lib.mkEnableOption "iio-sensor-proxy";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.dbus.packages = [ pkgs.iio-sensor-proxy ];
+    services.udev.packages = [ pkgs.iio-sensor-proxy ];
+    systemd.packages = [ pkgs.iio-sensor-proxy ];
+  };
+}

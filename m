From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wooting: add xinput support
Date: Sun, 29 Nov 2020 15:13:28 +0000
Message-ID: <105370.patch.24e3870dc6db@nixpkgs.nixlore.dev>
In-Reply-To: <105370@nixpkgs.nixlore.dev>
References: <105370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105370/commits/24e3870dc6dbca2f2144a37e5680dd05cc405b62
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds xinput support for Wooting keyboards to the
`hardware.wooting` NixOS module, enabled by setting the
`hardware.wooting.xinput.enable` option.

Signed-off-by: David Wood <david@davidtw.co>
---
 nixos/modules/hardware/wooting.nix            | 29 ++++++++++++++++---
 .../wooting-xinput-udev-rules/default.nix     | 25 ++++++++++++++++
 .../wooting-xinput.rules                      | 11 +++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 63 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix
 create mode 100644 pkgs/os-specific/linux/wooting-xinput-udev-rules/wooting-xinput.rules

diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
index ee550cbbf6b8..b501027bf807 100644
--- a/nixos/modules/hardware/wooting.nix
+++ b/nixos/modules/hardware/wooting.nix
@@ -1,12 +1,33 @@
 { config, lib, pkgs, ... }:
 
 with lib;
+let
+  cfg = config.hardware.wooting;
+in
 {
-  options.hardware.wooting.enable =
-    mkEnableOption "Enable support for Wooting keyboards";
+  options.hardware.wooting = {
+    enable = mkEnableOption "support for Wooting keyboards";
+    xinput.enable = mkEnableOption "xinput support for Wooting keyboards";
+  };
 
-  config = mkIf config.hardware.wooting.enable {
+  config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.wootility ];
-    services.udev.packages = [ pkgs.wooting-udev-rules ];
+
+    services.udev.packages =
+      [ pkgs.wooting-udev-rules ]
+      ++ (optional cfg.xinput.enable pkgs.wooting-xinput-udev-rules);
+
+    systemd.services = mkIf cfg.xinput.enable {
+      "wooting-xinput@" = {
+        description = "xboxdrv userspace driver for native Xbox 360 interface of Wooting keyboards";
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = ''
+            ${pkgs.xboxdrv}/bin/xboxdrv --type xbox360 --device-by-id 03eb:%I --silent --quiet \
+              --detach-kernel-driver --mimic-xpad
+          '';
+        };
+      };
+    };
   };
 }
diff --git a/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix
new file mode 100644
index 000000000000..1abc3030a258
--- /dev/null
+++ b/pkgs/os-specific/linux/wooting-xinput-udev-rules/default.nix
@@ -0,0 +1,25 @@
+{ stdenv }:
+
+stdenv.mkDerivation rec {
+  pname = "wooting-xinput-udev-rules";
+  version = "20210525";
+
+  # Source: https://wooting.helpscoutdocs.com/article/83-guide-configuring-xinput-support-for-the-wootings-under-linux
+  src = [ ./wooting-xinput.rules ];
+
+  unpackPhase = ":";
+
+  installPhase = ''
+    install -Dpm644 $src $out/lib/udev/rules.d/71-wooting.rules
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://wooting.helpscoutdocs.com/article/83-guide-configuring-xinput-support-for-the-wootings-under-linux";
+    description = ''
+      udev rules that give NixOS permission to communicate with Wooting keyboards in xinput mode
+    '';
+    platforms = platforms.linux;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ davidtwco ];
+  };
+}
diff --git a/pkgs/os-specific/linux/wooting-xinput-udev-rules/wooting-xinput.rules b/pkgs/os-specific/linux/wooting-xinput-udev-rules/wooting-xinput.rules
new file mode 100644
index 000000000000..2358a08f1ecc
--- /dev/null
+++ b/pkgs/os-specific/linux/wooting-xinput-udev-rules/wooting-xinput.rules
@@ -0,0 +1,11 @@
+# Wooting One
+SUBSYSTEM=="usb", ENV{PRODUCT}=="3eb/ff01/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@ff01"
+
+# Wooting Two
+SUBSYSTEM=="usb", ENV{PRODUCT}=="3eb/ff02/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@ff02"
+
+# Wooting Two Lekker Edition
+SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1210/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1210"
+
+# Wooting Two HE
+SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1220/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1220"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d186e8e27f08..69ab9e715f85 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21435,6 +21435,8 @@ in
 
   wooting-udev-rules = callPackage ../os-specific/linux/wooting-udev-rules { };
 
+  wooting-xinput-udev-rules = callPackage ../os-specific/linux/wooting-xinput-udev-rules { };
+
   wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
 
   wpa_supplicant_ro_ssids = wpa_supplicant.override {

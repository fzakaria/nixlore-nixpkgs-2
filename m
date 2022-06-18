From: "David Wood" <david@davidtw.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wooting: add `hardware.wooting.xinput`
Date: Sat, 18 Jun 2022 08:29:11 +0000
Message-ID: <178119.patch.acc483da207d@nixpkgs.nixlore.dev>
In-Reply-To: <178119@nixpkgs.nixlore.dev>
References: <178119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178119/commits/acc483da207d2ed9532287870844343a359d3c9b
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wood <david@davidtw.co>
---
 nixos/modules/hardware/wooting.nix | 47 +++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/wooting.nix b/nixos/modules/hardware/wooting.nix
index ee550cbbf6b8..b8f1d8f394a3 100644
--- a/nixos/modules/hardware/wooting.nix
+++ b/nixos/modules/hardware/wooting.nix
@@ -1,12 +1,51 @@
 { config, lib, pkgs, ... }:
 
 with lib;
+let
+  cfg = config.hardware.wooting;
+  xinput-rules = pkgs.writeTextFile {
+    name = "71-wooting-xinput.rules";
+    text = ''
+      # Wooting One
+      SUBSYSTEM=="usb", ENV{PRODUCT}=="3eb/ff01/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@03eb:ff01"
+
+      # Wooting Two
+      SUBSYSTEM=="usb", ENV{PRODUCT}=="3eb/ff02/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@03eb:ff02"
+
+      # Wooting Two Lekker Edition
+      SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1210/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1210"
+
+      # Wooting Two HE
+      SUBSYSTEM=="usb", ENV{PRODUCT}=="31e3/1220/*", ENV{INTERFACE}=="255/93/1", TAG+="systemd", ENV{SYSTEMD_WANTS}="wooting-xinput@31e3:1220"
+    '';
+  };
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
+    services.udev.packages = [
+      pkgs.wooting-udev-rules
+      (optional cfg.xinput.enable xinput-rules)
+    ];
+
+    systemd.services = mkIf cfg.xinput.enable {
+      "wooting-xinput@" = {
+        description = "xboxdrv userspace driver for native Xbox 360 interface of Wooting keyboards";
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = ''
+            ${pkgs.xboxdrv}/bin/xboxdrv --type xbox360 --device-by-id %I --silent --quiet \
+              --detach-kernel-driver --mimic-xpad
+          '';
+        };
+        unitConfig."StopWhenUnneeded" = true;
+      };
+    };
   };
 }

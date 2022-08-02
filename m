From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/module: add boot.initrd.osk-sdl
Date: Tue, 02 Aug 2022 13:58:51 +0000
Message-ID: <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
In-Reply-To: <184833@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833/commits/d8c928b42291f5c52b142e4a4e80778847018181
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix         |  1 +
 nixos/modules/profiles/qemu-guest.nix |  2 +-
 nixos/modules/system/boot/osk-sdl.nix | 86 +++++++++++++++++++++++++++
 3 files changed, 88 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/system/boot/osk-sdl.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8dac67f0c308..7f0376311646 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1246,6 +1246,7 @@
   ./system/boot/luksroot.nix
   ./system/boot/modprobe.nix
   ./system/boot/networkd.nix
+  ./system/boot/osk-sdl.nix
   ./system/boot/plymouth.nix
   ./system/boot/resolved.nix
   ./system/boot/shutdown.nix
diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
index 8b3df97ae0db..cf334c2cab8e 100644
--- a/nixos/modules/profiles/qemu-guest.nix
+++ b/nixos/modules/profiles/qemu-guest.nix
@@ -4,7 +4,7 @@
 { config, lib, ... }:
 
 {
-  boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "9p" "9pnet_virtio" ];
+  boot.initrd.availableKernelModules = [ "virtio_net" "virtio_pci" "virtio_mmio" "virtio_blk" "virtio_scsi" "virtio_gpu" "9p" "9pnet_virtio" ];
   boot.initrd.kernelModules = [ "virtio_balloon" "virtio_console" "virtio_rng" ];
 
   boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable)
diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
new file mode 100644
index 000000000000..346848ed73a4
--- /dev/null
+++ b/nixos/modules/system/boot/osk-sdl.nix
@@ -0,0 +1,86 @@
+{ config, lib, pkgs, utils, ... }:
+
+with lib;
+
+let
+  cfg = config.boot.initrd.osk-sdl;
+in
+{
+  options.boot.initrd.osk-sdl = {
+    enable = mkEnableOption (lib.mdDoc "osk-sdl in initrd") // {
+      description = lib.mdDoc ''
+        Whether to enable the osk-sdl on-screen keyboard in initrd to unlock LUKS.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    meta.maintainers = with maintainers; [ tomfitzhenry ];
+    assertions = [
+      {
+        assertion = cfg.enable -> config.boot.initrd.systemd.enable;
+        message = "boot.initrd.osk-sdl is only supported with boot.initrd.systemd.";
+      }
+    ];
+    boot.initrd.availableKernelModules = [
+      "evdev" # for entering pw
+    ];
+
+    boot.initrd.systemd = {
+      storePaths = with pkgs; [
+        dejavu_fonts
+        gnugrep
+        libGL
+        mesa.drivers
+        osk-sdl
+        "${systemd}/lib/systemd/systemd-reply-password"
+      ];
+      services = {
+        osk-sdl-ask-password = {
+          description = "Forward Password Requests to OSK-SDL";
+          conflicts = [
+            "shutdown.target"
+            "emergency.service"
+          ];
+          unitConfig.DefaultDependencies = false;
+          after = [
+            "systemd-vconsole-setup.service"
+          ];
+          before = [
+            "shutdown.target"
+          ];
+          script = ''
+            mkdir -p /run/opengl-driver/
+            cp -r ${pkgs.mesa.drivers}/* /run/opengl-driver/
+
+            for file in `ls /run/systemd/ask-password/*`; do
+              socket="$(cat "$file" | ${pkgs.gnugrep}/bin/grep "Socket=" | cut -d= -f2)"
+              ${pkgs.osk-sdl}/bin/osk-sdl -c ${pkgs.osk-sdl}/etc/osk.conf -d x -n x -k -s | ${pkgs.systemd}/lib/systemd/systemd-reply-password 1 "$socket"
+            done
+          '';
+        };
+      };
+
+      paths = {
+        osk-sdl-ask-password = {
+          description = "Forward Password Requests to OSK-SDL";
+          conflicts = [
+            "shutdown.target"
+            "emergency.service"
+          ];
+          unitConfig.DefaultDependencies = false;
+          before = [
+            "shutdown.target"
+            "paths.target"
+            "cryptsetup.target"
+          ];
+          wantedBy = [ "sysinit.target" ];
+          pathConfig = {
+            DirectoryNotEmpty = "/run/systemd/ask-password";
+            MakeDirectory = true;
+          };
+        };
+      };
+    };
+  };
+}

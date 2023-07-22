From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/boot/iso-media: init
Date: Sat, 22 Jul 2023 23:39:37 +0000
Message-ID: <244933.patch.d867c6f39f49@nixpkgs.nixlore.dev>
In-Reply-To: <244933@nixpkgs.nixlore.dev>
References: <244933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244933/commits/d867c6f39f49a69d1ca1e9e0f17f07a6537ce827
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new boot test using the new bootloader API and modern NixOS test API but not the latest!
---
 nixos/tests/boot/iso-media.nix | 69 ++++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 nixos/tests/boot/iso-media.nix

diff --git a/nixos/tests/boot/iso-media.nix b/nixos/tests/boot/iso-media.nix
new file mode 100644
index 000000000000..c122e13f421c
--- /dev/null
+++ b/nixos/tests/boot/iso-media.nix
@@ -0,0 +1,69 @@
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../../.. { inherit system config; }
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+with pkgs.lib;
+
+let
+  iso =
+    (import ../../lib/eval-config.nix {
+      inherit system;
+      modules = [
+        ../../modules/installer/cd-dvd/installation-cd-minimal.nix
+        ../../modules/testing/test-instrumentation.nix
+      ];
+    }).config.system.build.isoImage;
+
+  makeBootTest = name: bootloaders: extraMachineConfig:
+      makeTest {
+        name = "boot-" + name + "-with-${concatStringsSep "," bootloaders}";
+        nodes.machine = {
+          imports = [ extraMachineConfig ];
+
+          boot.loader.enabled = mkForce bootloaders;
+
+          virtualisation.useBootLoader = true;
+          virtualisation.memorySize = 768;
+        };
+        testScript =
+          ''
+            machine.start()
+            machine.wait_for_unit("multi-user.target")
+            machine.succeed("nix store verify --no-trust -r --option experimental-features nix-command /run/current-system")
+
+            with subtest("Check whether the channel got installed correctly"):
+                machine.succeed("nix-instantiate --dry-run '<nixpkgs>' -A hello")
+                machine.succeed("nix-env --dry-run -iA nixos.procps")
+
+            machine.shutdown()
+          '';
+        };
+
+    makeBootMediaTests = bootloaders: {
+      uefiCdrom = makeBootTest "uefi-cdrom" bootloaders {
+        virtualisation.useEFIBoot = true;
+        virtualisation.qemu.options = [ "cdrom=${iso}/iso/${iso.isoName}" ];
+      };
+
+      uefiUsb = makeBootTest "uefi-usb" bootloaders {
+        virtualisation.useEFIBoot = true;
+        virtualisation.qemu.options = [ "usb=${iso}/iso/${iso.isoName}" ];
+      };
+
+  } // optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
+      biosCdrom = makeBootTest "bios-cdrom" bootloaders {
+        virtualisation.qemu.options = [ "cdrom=${iso}/iso/${iso.isoName}" ];
+      };
+
+      biosUsb = makeBootTest "bios-usb" bootloaders {
+        virtualisation.qemu.options = [ "usb=${iso}/iso/${iso.isoName}" ];
+      };
+    };
+
+in
+  {
+    grub-only = makeBootMediaTests [ "grub" ];
+    hybrid = makeBootMediaTests [ "grub" "systemd-boot" ];
+  }

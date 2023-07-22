From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/tests/boot/iso-media: init
Date: Sat, 22 Jul 2023 20:41:22 +0000
Message-ID: <244907.patch.bd1badd422ee@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907/commits/bd1badd422ee81b5c41b23e82534face68103d32
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new boot test using the new bootloader API and modern NixOS test API but not the latest!
---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/boot/iso-media.nix | 93 ++++++++++++++++++++++++++++++++++
 2 files changed, 94 insertions(+)
 create mode 100644 nixos/tests/boot/iso-media.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c2114098fe05..ea6cb182ad0a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -151,6 +151,7 @@ in {
   blockbook-frontend = handleTest ./blockbook-frontend.nix {};
   blocky = handleTest ./blocky.nix {};
   boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix {};
+  iso-media-boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot/iso-media.nix { };
   bootspec = handleTestOn ["x86_64-linux"] ./bootspec.nix {};
   boot-stage1 = handleTest ./boot-stage1.nix {};
   borgbackup = handleTest ./borgbackup.nix {};
diff --git a/nixos/tests/boot/iso-media.nix b/nixos/tests/boot/iso-media.nix
new file mode 100644
index 000000000000..850b63b6bca0
--- /dev/null
+++ b/nixos/tests/boot/iso-media.nix
@@ -0,0 +1,93 @@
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
+  makeBootTest = name: bootloaders: { config, postTestScript ? "" }:
+      makeTest {
+        name = "boot-" + name + "-with-${concatStringsSep "," bootloaders}";
+        nodes.machine = {
+          imports = [ config ];
+
+          boot.loader = listToAttrs (map (bootloader: { name = bootloader; value.enable = true; }) bootloaders);
+
+          virtualisation.diskImage = null;
+          virtualisation.useBootLoader = true;
+          virtualisation.memorySize = 1024;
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
+            ${postTestScript}
+
+            machine.shutdown()
+          '';
+        };
+
+    makeBootMediaTests = bootloaders: {
+      uefiCdrom = makeBootTest "uefi-cdrom" bootloaders { config = {
+          virtualisation.useEFIBoot = true;
+          virtualisation.qemu.options = [
+            "-drive file=${iso}/iso/${iso.isoName},format=raw,if=none,media=cdrom,id=bootcd,readonly=on"
+            "-device ahci,id=ahci0"
+            "-device ide-cd,bus=ahci0.0,drive=bootcd,id=cd1,bootindex=1"
+          ];
+        };
+      };
+
+      uefiUsb = makeBootTest "uefi-usb" bootloaders { config = {
+          virtualisation.useEFIBoot = true;
+          virtualisation.qemu.options = [
+            "-drive file=${iso}/iso/${iso.isoName},format=raw,if=none,id=bootstick,readonly=on"
+            "-device nec-usb-xhci,id=xhci"
+            "-device usb-storage,bus=xhci.0,drive=bootstick"
+          ];
+        };
+      };
+
+  } // optionalAttrs (pkgs.stdenv.hostPlatform.system == "x86_64-linux") {
+      biosCdrom = makeBootTest "bios-cdrom" bootloaders {
+        config = {
+          virtualisation.qemu.options = [
+            "-drive file=${iso}/iso/${iso.isoName},format=raw,if=none,media=cdrom,id=bootcd,readonly=on"
+            "-device ahci,id=ahci0"
+            "-device ide-cd,bus=ahci0.0,drive=bootcd,id=cd1,bootindex=1"
+          ];
+        };
+      };
+
+      biosUsb = makeBootTest "bios-usb" bootloaders { config = {
+        virtualisation.qemu.options = [
+          "-drive file=${iso}/iso/${iso.isoName},format=raw,if=none,id=bootstick,readonly=on"
+          "-device nec-usb-xhci,id=xhci"
+          "-device usb-storage,bus=xhci.0,drive=bootstick"
+        ];
+      };
+    }; };
+
+in
+  {
+    grub-only = makeBootMediaTests [ "grub" ];
+    # systemd-boot only works on UEFI
+    hybrid = builtins.removeAttrs (makeBootMediaTests [ "grub" "systemd-boot" ]) [ "biosCdrom" "biosUsb" ];
+  }

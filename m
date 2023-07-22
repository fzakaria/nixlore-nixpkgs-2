From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/boot/uefi-on-legacy: init
Date: Sat, 22 Jul 2023 23:39:39 +0000
Message-ID: <244933.patch.41c5cb10da17@nixpkgs.nixlore.dev>
In-Reply-To: <244933@nixpkgs.nixlore.dev>
References: <244933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244933/commits/41c5cb10da17aff167b559979f1e3a3b85dea440
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/boot/uefi-on-legacy.nix | 48 +++++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/tests/boot/uefi-on-legacy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 521e12d4b86c..43e1212add0f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -133,6 +133,7 @@ in {
   blockbook-frontend = handleTest ./blockbook-frontend.nix {};
   blocky = handleTest ./blocky.nix {};
   boot = handleTestOn ["x86_64-linux" "aarch64-linux"] ./boot.nix {};
+  uefi-on-legacy = handleTestOn [ "x86_64-linux" ] ./boot/uefi-on-legacy.nix { };
   bootspec = handleTestOn ["x86_64-linux"] ./bootspec.nix {};
   boot-stage1 = handleTest ./boot-stage1.nix {};
   borgbackup = handleTest ./borgbackup.nix {};
diff --git a/nixos/tests/boot/uefi-on-legacy.nix b/nixos/tests/boot/uefi-on-legacy.nix
new file mode 100644
index 000000000000..36b3ca04e203
--- /dev/null
+++ b/nixos/tests/boot/uefi-on-legacy.nix
@@ -0,0 +1,48 @@
+{ system ? builtins.currentSystem,
+  config ? {},
+  pkgs ? import ../../.. { inherit system config; }
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+with pkgs.lib;
+
+assert pkgs.stdenv.hostPlatform.system == "x86_64-linux";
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
+    makeBootTestWithCompatLayer = name: bootloaders: config:
+    makeBootTest "${name}-with-uefi-compatibility" bootloaders {
+      config = {
+        imports = [ config ];
+
+        boot.firmware.uefi-compatibility.enable = true;
+      };
+
+      postTestScript = ''
+        with subtest("Assert UEFI environment is detected by Linux"):
+          machine.succeed("test -d /sys/firmware/efi")
+      '';
+    };
+
+    makeBootMediaTests = bootloaders: optionalAttrs  {
+      biosCdrom = makeBootTestWithCompatLayer "bios-cdrom" bootloaders {
+        virtualisation.qemu.options = [ "-cdrom=${iso}/iso/${iso.isoName}" ];
+      };
+
+      biosUsb = makeBootTestWithCompatLayer "bios-usb" bootloaders {
+        virtualisation.qemu.options = [ "-usb=${iso}/iso/${iso.isoName}" ];
+      };
+    };
+
+in
+  {
+    grub = makeBootMediaTests [ "grub" ];
+    systemd-boot = makeBootMediaTests [ "systemd-boot" ];
+  }

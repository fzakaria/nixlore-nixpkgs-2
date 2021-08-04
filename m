From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sd-card: add extraRpiFirmwareConfig option
Date: Wed, 04 Aug 2021 15:55:25 +0000
Message-ID: <132677.patch.5dc813f3b1b3@nixpkgs.nixlore.dev>
In-Reply-To: <132677@nixpkgs.nixlore.dev>
References: <132677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132677/commits/5dc813f3b1b37628c2a13cb02e74a8cefe7b49b7
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image-aarch64.nix     | 2 ++
 .../installer/sd-card/sd-image-armv7l-multiplatform.nix  | 2 ++
 nixos/modules/installer/sd-card/sd-image-raspberrypi.nix | 3 +++
 nixos/modules/installer/sd-card/sd-image.nix             | 9 +++++++++
 4 files changed, 16 insertions(+)

diff --git a/nixos/modules/installer/sd-card/sd-image-aarch64.nix b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
index 165e2aac27b4..ff4679f2adfe 100644
--- a/nixos/modules/installer/sd-card/sd-image-aarch64.nix
+++ b/nixos/modules/installer/sd-card/sd-image-aarch64.nix
@@ -45,6 +45,8 @@
         # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
         # when attempting to show low-voltage or overtemperature warnings.
         avoid_warnings=1
+
+        ${config.sdImage.extraRpiFirmwareConfig}
       '';
       in ''
         (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
diff --git a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
index 57efeca3c624..61e061075be7 100644
--- a/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
+++ b/nixos/modules/installer/sd-card/sd-image-armv7l-multiplatform.nix
@@ -49,6 +49,8 @@
         # Prevent the firmware from smashing the framebuffer setup done by the mainline kernel
         # when attempting to show low-voltage or overtemperature warnings.
         avoid_warnings=1
+
+        ${config.sdImage.extraRpiFirmwareConfig}
       '';
       in ''
         (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
diff --git a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
index 83850f4c1158..f083ef6ce46f 100644
--- a/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
+++ b/nixos/modules/installer/sd-card/sd-image-raspberrypi.nix
@@ -26,6 +26,9 @@
 
         [pi1]
         kernel=u-boot-rpi1.bin
+
+        [all]
+        ${config.sdImage.extraRpiFirmwareConfig}
       '';
       in ''
         (cd ${pkgs.raspberrypifw}/share/raspberrypi/boot && cp bootcode.bin fixup*.dat start*.elf $NIX_BUILD_TOP/firmware/)
diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
index 2a10a77300e8..ee982a72e984 100644
--- a/nixos/modules/installer/sd-card/sd-image.nix
+++ b/nixos/modules/installer/sd-card/sd-image.nix
@@ -150,6 +150,15 @@ in
         Whether to configure the sd image to expand it's partition on boot.
       '';
     };
+
+    extraRpiFirmwareConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra options that will be appended to the <literal>/boot/firmware/config.txt</literal> file.
+        For possible values, see: https://www.raspberrypi.org/documentation/configuration/config-txt/
+      '';
+    };
   };
 
   config = {

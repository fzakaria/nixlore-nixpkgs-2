From: "Sachi King" <nakato@nakato.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: fix build on Allwinner sunxi platforms
Date: Tue, 29 Aug 2023 10:03:50 +0000
Message-ID: <252111.patch.7996ed0089b1@nixpkgs.nixlore.dev>
In-Reply-To: <252111@nixpkgs.nixlore.dev>
References: <252111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252111/commits/7996ed0089b1542afac0d958d03349796fd500f1
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

U-boot currently fails to build on Allwinner sunxi platforms with
support for SCP firmware. Providing a SCP firmware is optional, however
u-boot emits an error if not explicitly disabled.  It is recommended to
pass "/dev/null" via the SCP environment variable to explicitly disable
the error[0].

```
binman: Filename 'scp.bin' not found in input path (.,.,./board/sunxi,arch/arm/dts) (cwd='/build/u-boot-2023.07.02')
make: *** [Makefile:1111: .binman_stamp] Error 1
```

The expected firmware for SCP is Crust[1].  It exists to implement forms
of deep sleep.  It is especially useful on devices with batteries, such
as the PinePhone, and handles shutdown/reboot on devices without a PMIC.

Crust is supported upstream in u-boot since 2021.01-rc1 and ARM
Trusted Firmware-A since v2.3.  The patches required for Crust to
co-exist with the Linux kernel however are not upstream.

As the SCP firmware is optional, and any previously building forms of
uboot for these boards would have been built without Crust, excluding it
restores functionality without unexpectedly removing a feature.
Further including it would potentially break booting with unpatched
kernels, I have not attempted to test this.

I do not have access to any of these devices.  This was found as I'm
starting to attempt to bootstrap the OrangePi Prime which contains an
Allwinner H5.

[0]: https://elixir.bootlin.com/u-boot/v2023.07.02/source/board/sunxi/README.sunxi64#L85
[1]: https://github.com/crust-firmware/crust
---
 pkgs/misc/uboot/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ce4e18b656ad4..cb23385af362a 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -333,6 +333,7 @@ in {
     defconfig = "a64-olinuxino-emmc_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -346,6 +347,7 @@ in {
     defconfig = "orangepi_zero_plus2_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -366,6 +368,7 @@ in {
     defconfig = "orangepi_3_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinnerH6}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -379,6 +382,7 @@ in {
     defconfig = "pine64_plus_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -386,6 +390,7 @@ in {
     defconfig = "pine64-lts_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -393,6 +398,7 @@ in {
     defconfig = "pinebook_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
@@ -534,6 +540,7 @@ in {
     defconfig = "sopine_baseboard_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
     BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    SCP = "/dev/null";
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 

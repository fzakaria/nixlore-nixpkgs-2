From: "Marcel Novotny" <marceln@xcroco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] Rebase
Date: Tue, 25 May 2021 23:58:21 +0000
Message-ID: <124440.patch.be43e4fb3073@nixpkgs.nixlore.dev>
In-Reply-To: <124440@nixpkgs.nixlore.dev>
References: <124440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124440/commits/be43e4fb307366c96b0b30081aa5258c99e5c220
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/arm-trusted-firmware/default.nix | 6 ++++++
 pkgs/misc/uboot/default.nix                | 7 +++++++
 2 files changed, 13 insertions(+)

diff --git a/pkgs/misc/arm-trusted-firmware/default.nix b/pkgs/misc/arm-trusted-firmware/default.nix
index f5500d207a1d..d1ef173ab311 100644
--- a/pkgs/misc/arm-trusted-firmware/default.nix
+++ b/pkgs/misc/arm-trusted-firmware/default.nix
@@ -79,6 +79,12 @@ in {
     extraMeta.platforms = ["aarch64-linux"];
     filesToInstall = ["build/${platform}/release/bl31.bin"];
   };
+  armTrustedFirmwareAllwinnerH616 = buildArmTrustedFirmware rec {
+    platform = "sun50i_h616";
+    extraMeta.platforms = ["aarch64-linux"];
+    filesToInstall = ["build/${platform}/release/bl31.bin"];
+  };
+
 
   armTrustedFirmwareAllwinnerH616 = buildArmTrustedFirmware rec {
     platform = "sun50i_h616";
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index cea406667d60..2eb7c3aa8589 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -271,6 +271,13 @@ in {
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
+  ubootOrangePiZero2 = buildUBoot {
+    defconfig = "orangepi_zero2_defconfig";
+    extraMeta.platforms = ["aarch64-linux"];
+    BL31 = "${armTrustedFirmwareAllwinner}/bl31.bin";
+    filesToInstall = ["u-boot-sunxi-with-spl.bin"];
+  };
+
   ubootOrangePiZero = buildUBoot {
     defconfig = "orangepi_zero_defconfig";
     extraMeta.platforms = ["armv7l-linux"];

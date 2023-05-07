From: "Elmar Athmer" <elmar@athmer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ubootRockchipTools: init
Date: Sun, 07 May 2023 06:02:34 +0000
Message-ID: <230452.patch.08695160e5d7@nixpkgs.nixlore.dev>
In-Reply-To: <230452@nixpkgs.nixlore.dev>
References: <230452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230452/commits/08695160e5d7168929d2a9e9aed1e3b7814d6fbc
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 25 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 26 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 517f9e784a61..abebe6968bc6 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -21,6 +21,7 @@
 , armTrustedFirmwareRK3399
 , armTrustedFirmwareS905
 , buildPackages
+, pkgs
 }:
 
 let
@@ -145,6 +146,30 @@ in {
     ];
   };
 
+  ubootRockchipTools = stdenv.mkDerivation ({
+    src = fetchFromGitHub {
+      owner = "rockchip-linux";
+      repo = "u-boot";
+      rev = "ef1dd650042f61915c4859ecc94623a09a3529fa";
+      sha256 = "sha256-w0hp1UGxCtSBlu9YJx6KUjeHfPCB+QqoNDlLp7AshoM=";
+    };
+
+    name = "uboot-rockchip-tools";
+    configurePhase = "make allnoconfig";
+    makeFlags = "CONFIG_ARCH_ROCKCHIP=y NO_SDL=1 tools";
+    installPhase = ''
+      mkdir -p $out/bin
+      cp tools/loaderimage tools/trust_merger $out/bin
+    '';
+
+    meta = with lib; {
+      homepage = "https://opensource.rock-chips.com/wiki_U-Boot";
+      description = "Tools required to create u-boot images for rockchip based boards";
+      license = licenses.gpl2;
+      maintainers = with maintainers; [ zauberpony ];
+    };
+  });
+
   ubootA20OlinuxinoLime = buildUBoot {
     defconfig = "A20-OLinuXino-Lime_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5b20993fe074..9dc8ba7c0b51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28546,6 +28546,7 @@ with pkgs;
   inherit (callPackage ../misc/uboot {})
     buildUBoot
     ubootTools
+    ubootRockchipTools
     ubootA20OlinuxinoLime
     ubootA20OlinuxinoLime2EMMC
     ubootBananaPi

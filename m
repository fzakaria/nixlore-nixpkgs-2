From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rtl8723bs-firmware: remove
Date: Wed, 14 Jun 2023 16:31:59 +0000
Message-ID: <237791.patch.7987e2c1ca27@nixpkgs.nixlore.dev>
In-Reply-To: <237791@nixpkgs.nixlore.dev>
References: <237791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237791/commits/7987e2c1ca27a3e7860f1bfdbdbd3ed5628e6c9a
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../firmware/rtl8723bs-firmware/default.nix   | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/firmware/rtl8723bs-firmware/default.nix

diff --git a/pkgs/os-specific/linux/firmware/rtl8723bs-firmware/default.nix b/pkgs/os-specific/linux/firmware/rtl8723bs-firmware/default.nix
deleted file mode 100644
index 8e486e1c4b2c..000000000000
--- a/pkgs/os-specific/linux/firmware/rtl8723bs-firmware/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, stdenvNoCC, linuxPackages }:
-with lib;
-stdenvNoCC.mkDerivation {
-  pname = "rtl8723bs-firmware";
-  version = linuxPackages.rtl8723bs.version;
-  inherit (linuxPackages.rtl8723bs) src;
-
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p                "$out/lib/firmware/rtlwifi"
-    cp rtl8723bs_nic.bin    "$out/lib/firmware/rtlwifi"
-    cp rtl8723bs_wowlan.bin "$out/lib/firmware/rtlwifi"
-  '';
-
-  meta = with lib; {
-    description = "Firmware for RealTek 8723bs";
-    homepage = "https://github.com/hadess/rtl8723bs";
-    license = licenses.unfreeRedistributableFirmware;
-    maintainers = with maintainers; [ elitak ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55b14c6948c5..591c2d7b50af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28028,8 +28028,6 @@ with pkgs;
 
   rtl8192su-firmware = callPackage ../os-specific/linux/firmware/rtl8192su-firmware { };
 
-  rtl8723bs-firmware = callPackage ../os-specific/linux/firmware/rtl8723bs-firmware { };
-
   rtl8761b-firmware = callPackage ../os-specific/linux/firmware/rtl8761b-firmware { };
 
   rtw88-firmware = callPackage ../os-specific/linux/firmware/rtw88-firmware { };

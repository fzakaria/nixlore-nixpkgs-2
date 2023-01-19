From: "Derek LaHousse" <derek@seaofdirac.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] build u-boot for espressobin
Date: Thu, 19 Jan 2023 23:13:59 +0000
Message-ID: <211673.patch.acaa3d022e01@nixpkgs.nixlore.dev>
In-Reply-To: <211673@nixpkgs.nixlore.dev>
References: <211673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211673/commits/acaa3d022e016869f93d8f7d67fb303d159525e7
X-GitHub-Login: ManoftheSea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 11 +++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 2358a59f5d5a..014417cea1ac 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -194,6 +194,17 @@ in {
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
+  ubootEspressobin = buildUBoot rec {
+    defconfig = "mvebu_espressobin-88f3720_defconfig";
+    extraMeta.platforms = ["aarch64-linux"];
+    filesToInstall = ["u-boot.bin"];
+    src = fetchurl {
+      url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${version}.tar.bz2";
+      sha256 = "03wm651ix783s4idj223b0nm3r6jrdnrxs1ncs8s128g72nknhk9";
+    };
+    version = "2023.01";
+  };
+
   ubootGuruplug = buildUBoot {
     defconfig = "guruplug_defconfig";
     extraMeta.platforms = ["armv5tel-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3964f7b6603..3f90ca6ac919 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26454,6 +26454,7 @@ with pkgs;
     ubootAmx335xEVM
     ubootClearfog
     ubootCubieboard2
+    ubootEspressobin
     ubootGuruplug
     ubootJetsonTK1
     ubootLibreTechCC

From: "Travis Whitton" <travis@sharpspring.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uboot: add ATF for ubootNanoPCT4
Date: Wed, 24 Feb 2021 22:53:23 +0000
Message-ID: <114293.patch.a4b21085fa83@nixpkgs.nixlore.dev>
In-Reply-To: <114293@nixpkgs.nixlore.dev>
References: <114293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114293/commits/a4b21085fa836e545dcbd905e27329563c389c6e
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index f8f3df665d4a..6c59c13d12e2 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -192,6 +192,7 @@ in {
       platforms = ["aarch64-linux"];
       license = lib.licenses.unfreeRedistributableFirmware;
     };
+    BL31="${armTrustedFirmwareRK3399}/bl31.elf";
     filesToInstall = ["u-boot.itb" "idbloader.img"];
     postBuild = ''
       ./tools/mkimage -n rk3399 -T rksd -d ${rkbin}/rk33/rk3399_ddr_800MHz_v1.24.bin idbloader.img

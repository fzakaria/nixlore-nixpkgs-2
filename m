From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnu-efi: fix riscv64
Date: Sat, 03 Jun 2023 18:50:05 +0000
Message-ID: <235812.patch.b3f970666a5a@nixpkgs.nixlore.dev>
In-Reply-To: <235812@nixpkgs.nixlore.dev>
References: <235812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235812/commits/b3f970666a5ab84fb2692a584ad40fc58ec92547
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use upstream patch to enable builds on riscv64.

Signed-off-by: Jack Leightcap <jack@leightcap.com>
---
 pkgs/development/libraries/gnu-efi/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
index 4da4eec78580..81b9c5880251 100644
--- a/pkgs/development/libraries/gnu-efi/default.nix
+++ b/pkgs/development/libraries/gnu-efi/default.nix
@@ -1,5 +1,4 @@
-{ lib, stdenv, buildPackages, fetchurl, pciutils
-, gitUpdater }:
+{ lib, stdenv, buildPackages, fetchpatch, fetchurl, pciutils, gitUpdater }:
 
 stdenv.mkDerivation rec {
   pname = "gnu-efi";
@@ -14,6 +13,13 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "stackprotector" ];
 
+  patches = [
+    (fetchpatch {
+      url = "https://sourceforge.net/p/gnu-efi/patches/88/attachment/riscv64-fix-efibind.h-missing-duplicate-types.patch";
+      sha256 = "sha256-fUAxj1/U9J2A1zMEdnh62+WnVmQ9hrrYwMFppBz1Y1g=";
+    })
+  ];
+
   makeFlags = [
     "PREFIX=\${out}"
     "HOSTCC=${buildPackages.stdenv.cc.targetPrefix}cc"
@@ -29,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "GNU EFI development toolchain";
     homepage = "https://sourceforge.net/projects/gnu-efi/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = remove "riscv32-linux" platforms.linux;
     maintainers = with maintainers; [ ];
   };
 }

From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wargus: remove download of data files
Date: Thu, 29 Dec 2022 02:03:57 +0000
Message-ID: <208180.patch.c17f2c8fdd6a@nixpkgs.nixlore.dev>
In-Reply-To: <208180@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180/commits/c17f2c8fdd6a6d38a5a536082fe1bdb64f6ad297
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/wargus/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
index ca4b70923eca..47e6d583aece 100644
--- a/pkgs/games/wargus/default.nix
+++ b/pkgs/games/wargus/default.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, callPackage, fetchFromGitHub
-, fetchurl, runCommand, unzip, bchunk, p7zip
+, requireFile, runCommand, p7zip
 , cmake, pkg-config, makeWrapper
 , zlib, bzip2, libpng
 , dialog, python3, cdparanoia, ffmpeg
@@ -8,20 +8,19 @@
 let
   stratagus = callPackage ./stratagus.nix {};
 
-  dataDownload = fetchurl {
-    url = "https://archive.org/download/warcraft-ii-tides-of-darkness_202105/Warcess.zip";
-    sha256 = "0yxgvf8xpv1w2bjmny4a38pa3xcdgqckk9abj21ilkc5zqzqmm9b";
+  dataDownload = requireFile {
+    message = ''
+      Provide a Warcraft II CD-ROM image.
+    '';
+    name = "WC2BTDP01.iso";
+    sha256 = "0wc4wqb9afxykah8lq1jw0sl564j5gs1shrr67cflfsaiscr4qxm";
   };
 
   data = runCommand "warcraft2" {
-    buildInputs = [ unzip bchunk p7zip ];
+    buildInputs = [ p7zip ];
     meta.license = lib.licenses.unfree;
   } ''
-    unzip ${dataDownload} "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue}
-    bchunk "Warcraft.II.Tides.of.Darkness/Warcraft II - Tides of Darkness (1995)/games/WarcrafD/cd/"{WC2BTDP.img,WC2BTDP.cue} WC2BTDP
-    rm -r Warcraft.II.Tides.of.Darkness
-    7z x WC2BTDP01.iso
-    rm WC2BTDP*.{iso,cdr}
+    7z x ${dataDownload}
     cp -r DATA $out
   '';
 

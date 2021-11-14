From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 7zz: don't depend on p7zip for build
Date: Sun, 14 Nov 2021 16:43:08 +0000
Message-ID: <145960.patch.0d48a65f97f8@nixpkgs.nixlore.dev>
In-Reply-To: <145960@nixpkgs.nixlore.dev>
References: <145960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145960/commits/0d48a65f97f8599a552d8a08f87177c7fedf0ac6
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/7zz/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
index 8d23b3a5c3c3..6c3bdd0ac82c 100644
--- a/pkgs/tools/archivers/7zz/default.nix
+++ b/pkgs/tools/archivers/7zz/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, p7zip }:
+{ stdenv, lib, fetchurl, unar }:
 
 # https://sourceforge.net/p/sevenzip/discussion/45797/thread/7fe6c21efa/
 stdenv.mkDerivation rec {
@@ -6,10 +6,12 @@ stdenv.mkDerivation rec {
   version = "21.04";
 
   src = fetchurl {
-    url = "https://7-zip.org/a/7z${lib.replaceStrings ["." ] [""] version}-src.7z";
+    url = "https://7-zip.org/a/7z${lib.replaceStrings [ "." ] [ "" ] version}-src.7z";
     sha256 = "sha256-XmuEyIJAJQM0ZbgrW02lQ2rp4KFDBjLXKRaTfY+VCOg=";
   };
 
+  unpackCmd = "unar $src -D";
+
   sourceRoot = "CPP/7zip/Bundles/Alone2";
 
   # we need https://github.com/nidud/asmc/tree/master/source/asmc/linux in order
@@ -19,7 +21,7 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [ "-Wno-error=maybe-uninitialized" ];
 
-  nativeBuildInputs = [ p7zip ];
+  nativeBuildInputs = [ unar ];
 
   enableParallelBuilding = true;
 

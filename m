From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttmkfdir: fix cross-compilation
Date: Sun, 25 Sep 2022 11:22:41 +0000
Message-ID: <192878.patch.968cde23a669@nixpkgs.nixlore.dev>
In-Reply-To: <192878@nixpkgs.nixlore.dev>
References: <192878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192878/commits/968cde23a669b858073c2cc392e64737c18caacf
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ttmkfdir/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ttmkfdir/default.nix b/pkgs/tools/misc/ttmkfdir/default.nix
index 77bc9f172c6f..e5c5ae7d41f2 100644
--- a/pkgs/tools/misc/ttmkfdir/default.nix
+++ b/pkgs/tools/misc/ttmkfdir/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, freetype, fontconfig, libunwind, libtool, flex, bison }:
+{ lib, stdenv, fetchurl, freetype, libtool, flex, bison, pkg-config }:
 
 stdenv.mkDerivation {
   pname = "ttf-mkfontdir";
@@ -20,11 +20,19 @@ stdenv.mkDerivation {
       ./cstring.patch # also fixes some other compilation issues (freetype includes)
     ];
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "libtool " "libtool --tag=CXX " \
+      --replace "CXX=" "#CXX=" \
+      --replace "freetype-config" "${stdenv.cc.targetPrefix}pkg-config freetype2"
+  '';
+
   preInstall = ''
     mkdir -p $out; makeFlags="DESTDIR=$out BINDIR=/bin"
   '';
 
-  buildInputs = [freetype fontconfig libunwind libtool flex bison];
+  nativeBuildInputs = [ libtool flex bison pkg-config ];
+  buildInputs = [ freetype ];
 
   meta = {
     description = "Create fonts.dir for TTF font directory";

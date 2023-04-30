From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libvisio: set strictDeps, remove unneeded configureFlags
Date: Sun, 30 Apr 2023 07:30:41 +0000
Message-ID: <229072.patch.fd955a683f7c@nixpkgs.nixlore.dev>
In-Reply-To: <229072@nixpkgs.nixlore.dev>
References: <229072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229072/commits/fd955a683f7c768e259120db083b91fa361a14de
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvisio/default.nix            | 26 +++++++++++++------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/libvisio/default.nix b/pkgs/development/libraries/libvisio/default.nix
index 42051fe66a63..cbba13f672e7 100644
--- a/pkgs/development/libraries/libvisio/default.nix
+++ b/pkgs/development/libraries/libvisio/default.nix
@@ -1,5 +1,18 @@
-{ lib, stdenv, fetchurl, boost, libwpd, libwpg, pkg-config, zlib, gperf
-, librevenge, libxml2, icu, perl, cppunit, doxygen
+{ lib
+, stdenv
+, fetchurl
+, boost
+, libwpd
+, libwpg
+, pkg-config
+, zlib
+, gperf
+, librevenge
+, libxml2
+, icu
+, perl
+, cppunit
+, doxygen
 }:
 
 stdenv.mkDerivation rec {
@@ -13,12 +26,9 @@ stdenv.mkDerivation rec {
     sha256 = "0k7adcbbf27l7n453cca1m6s9yj6qvb5j6bsg2db09ybf3w8vbwg";
   };
 
-  nativeBuildInputs = [ pkg-config cppunit doxygen ];
-  buildInputs = [ boost libwpd libwpg zlib gperf librevenge libxml2 icu perl ];
-
-  configureFlags = [
-    "--disable-werror"
-  ];
+  strictDeps = true;
+  nativeBuildInputs = [ pkg-config doxygen perl gperf ];
+  buildInputs = [ boost libwpd libwpg zlib librevenge libxml2 icu cppunit ];
 
   doCheck = true;
 

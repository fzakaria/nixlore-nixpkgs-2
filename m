From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pciutils: fix build on darwin
Date: Thu, 24 Sep 2020 02:03:47 +0000
Message-ID: <98609.patch.00bf15f23c6d@nixpkgs.nixlore.dev>
In-Reply-To: <98609@nixpkgs.nixlore.dev>
References: <98609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98609/commits/00bf15f23c6d8e2f79dcd0a9f607065e6f0d9fab
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add IOKit to macOS prereqs, and patch Makefile to use $CC
---
 pkgs/tools/system/pciutils/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
index 1814d4b9765f..cf6616417ed0 100644
--- a/pkgs/tools/system/pciutils/default.nix
+++ b/pkgs/tools/system/pciutils/default.nix
@@ -1,5 +1,6 @@
 { stdenv, fetchurl, pkgconfig, zlib, kmod, which
 , static ? stdenv.targetPlatform.isStatic
+, darwin ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -11,7 +12,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ zlib kmod which ];
+  buildInputs = [ zlib kmod which ] ++
+    stdenv.lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.IOKit;
+
+  preConfigure = if stdenv.cc.isGNU then null else ''
+    substituteInPlace Makefile --replace 'CC=$(CROSS_COMPILE)gcc' ""
+  '';
 
   makeFlags = [
     "SHARED=${if static then "no" else "yes"}"

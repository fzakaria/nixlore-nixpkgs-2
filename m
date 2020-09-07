From: "Pyry Kontio" <pyry.kontio@drasa.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: enable static build on musl
Date: Mon, 07 Sep 2020 17:17:36 +0000
Message-ID: <97376.patch.977cd6f362bd@nixpkgs.nixlore.dev>
In-Reply-To: <97376@nixpkgs.nixlore.dev>
References: <97376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97376/commits/977cd6f362bd85fd9eea47928ad7dd966450f4d8
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the --enable-static configuration flag that is required in
the case of static builds. Removes explicit mentions of glibc,
and uses generic `stdenv.cc.libc`. The static attribute of the
libc is passed only when it exists.
---
 pkgs/tools/networking/dropbear/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/dropbear/default.nix b/pkgs/tools/networking/dropbear/default.nix
index dcb05eb84842..d0d19f84fba9 100644
--- a/pkgs/tools/networking/dropbear/default.nix
+++ b/pkgs/tools/networking/dropbear/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, glibc, zlib
+{ stdenv, lib, fetchurl, zlib
 , enableStatic ? false
 , sftpPath ? "/run/current-system/sw/libexec/sftp-server"
 }:
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   dontDisableStatic = enableStatic;
 
-  configureFlags = lib.optional enableStatic "LDFLAGS=-static";
+  configureFlags = lib.optional enableStatic "LDFLAGS=-static --enable-static";
 
   CFLAGS = "-DSFTPSERVER_PATH=\\\"${sftpPath}\\\"";
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     ./pass-path.patch
   ];
 
-  buildInputs = [ zlib ] ++ lib.optionals enableStatic [ glibc.static zlib.static ];
+  buildInputs = [ zlib ] ++ lib.optionals enableStatic [ zlib.static ] ++ lib.optionals (enableStatic && stdenv.cc.libc ? static) [ stdenv.cc.libc.static ];
 
   meta = with stdenv.lib; {
     homepage = "http://matt.ucc.asn.au/dropbear/dropbear.html";

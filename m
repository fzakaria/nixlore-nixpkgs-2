From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wv: patch FHS path in configure
Date: Mon, 22 Feb 2021 13:48:02 +0000
Message-ID: <114003.patch.3d7000fcb3d8@nixpkgs.nixlore.dev>
In-Reply-To: <114003@nixpkgs.nixlore.dev>
References: <114003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114003/commits/3d7000fcb3d8bbacb265f0e73fa9f173e019d09a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed "./configure: line 1: /usr/bin/file: not found" in build log.
---
 pkgs/tools/misc/wv/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/wv/default.nix b/pkgs/tools/misc/wv/default.nix
index 32cdeaa28867..391868168cc0 100644
--- a/pkgs/tools/misc/wv/default.nix
+++ b/pkgs/tools/misc/wv/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, zlib, imagemagick, libpng, glib, pkg-config, libgsf
-, libxml2, bzip2 }:
+, libxml2, bzip2, file }:
 
 stdenv.mkDerivation rec {
   pname = "wv";
@@ -10,6 +10,11 @@ stdenv.mkDerivation rec {
     sha256 = "17f16lkdv1c3amaz2hagiicih59ynpp4786k1m2qa1sw68xhswsc";
   };
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace "/usr/bin/file" "${file}/bin/file"
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zlib imagemagick libpng glib libgsf libxml2 bzip2 ];
 

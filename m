From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gringo: build using python3
Date: Fri, 25 Nov 2022 04:13:54 +0000
Message-ID: <202771.patch.4951b32a22e5@nixpkgs.nixlore.dev>
In-Reply-To: <202771@nixpkgs.nixlore.dev>
References: <202771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202771/commits/4951b32a22e5aad898d98601b9a99829b10db9b8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gringo/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/gringo/default.nix b/pkgs/tools/misc/gringo/default.nix
index cbaa96110722..c373e6695eac 100644
--- a/pkgs/tools/misc/gringo/default.nix
+++ b/pkgs/tools/misc/gringo/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl,
+{ lib, stdenv, fetchurl, fetchpatch,
   bison, re2c, sconsPackages,
   libcxx, libcxxabi
 }:
@@ -12,9 +12,16 @@ stdenv.mkDerivation rec {
     sha256 = "16k4pkwyr2mh5w8j91vhxh9aff7f4y31npwf09w6f8q63fxvpy41";
   };
 
-  buildInputs = [ bison re2c sconsPackages.scons_3_1_2 ];
+  nativeBuildInputs = [ sconsPackages.scons_latest ];
+
+  buildInputs = [ bison re2c ];
 
   patches = [
+    (fetchpatch {
+      name = "sconscript-to-python3.patch";
+      url = "https://git.alpinelinux.org/aports/plain/community/gringo/sconscript-to-python3.patch?id=91d09eea75c1443c1d776f4d22193cbde18da491";
+      hash = "sha256-SvrewHv5ThCMGbdbj48xOqHBnXYpwTyPNG3Ia8I7puU=";
+    })
     ./gringo-4.5.4-cmath.patch
     ./gringo-4.5.4-to_string.patch
   ];

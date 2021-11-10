From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gmp: switch to pname+version, formatting, cleanups
Date: Wed, 10 Nov 2021 19:28:16 +0000
Message-ID: <145405.patch.a1313a0be12f@nixpkgs.nixlore.dev>
In-Reply-To: <145405@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405/commits/a1313a0be12fc34b0d7c4ff8ba7342a26cf9af3f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/5.1.x.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/gmp/5.1.x.nix b/pkgs/development/libraries/gmp/5.1.x.nix
index ea6a7ee42310..7d0ad61d11b4 100644
--- a/pkgs/development/libraries/gmp/5.1.x.nix
+++ b/pkgs/development/libraries/gmp/5.1.x.nix
@@ -3,13 +3,16 @@
 , withStatic ? stdenv.hostPlatform.isStatic
 }:
 
-let inherit (lib) optional; in
-
 let self = stdenv.mkDerivation rec {
-  name = "gmp-5.1.3";
-
-  src = fetchurl { # we need to use bz2, others aren't in bootstrapping stdenv
-    urls = [ "mirror://gnu/gmp/${name}.tar.bz2" "ftp://ftp.gmplib.org/pub/${name}/${name}.tar.bz2" ];
+  pname = "gmp";
+  version = "5.1.3";
+
+  src = fetchurl {
+    # we need to use bz2, others aren't in bootstrapping stdenv
+    urls = [
+      "mirror://gnu/gmp/gmp-${version}.tar.bz2"
+      "ftp://ftp.gmplib.org/pub/gmp-${version}/gmp-${version}.tar.bz2"
+    ];
     sha256 = "0q5i39pxrasgn9qdxzpfbwhh11ph80p57x6hf48m74261d97j83m";
   };
 
@@ -21,7 +24,7 @@ let self = stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ m4 ];
 
-  patches = if stdenv.isDarwin then [ ./need-size-t.patch ] else null;
+  patches = lib.optional stdenv.isDarwin [ ./need-size-t.patch ];
 
   configureFlags = [
     "--with-pic"
@@ -36,8 +39,8 @@ let self = stdenv.mkDerivation rec {
     # ARM optimization flags via /proc/cpuinfo (and is also
     # broken on multicore CPUs). Avoid this impurity.
     "--build=${stdenv.buildPlatform.config}"
-  ] ++ optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
-    ++ optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
+  ] ++ lib.optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
+    ++ lib.optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
     ;
 
   doCheck = true;
@@ -75,6 +78,7 @@ let self = stdenv.mkDerivation rec {
 
     platforms = platforms.all;
     badPlatforms = [ "x86_64-darwin" ];
+    maintainers = with maintainers; [ ];
   };
 };
   in self

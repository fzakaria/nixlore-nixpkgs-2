From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gmp: switch to pname+version, cleanup, minor formatting
Date: Wed, 10 Nov 2021 19:28:17 +0000
Message-ID: <145405.patch.134a53482ddf@nixpkgs.nixlore.dev>
In-Reply-To: <145405@nixpkgs.nixlore.dev>
References: <145405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145405/commits/134a53482ddf951a7081b49654b1ddedb280e496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gmp/6.x.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/gmp/6.x.nix b/pkgs/development/libraries/gmp/6.x.nix
index 6228b6aaab9e..4aa5eb817e9e 100644
--- a/pkgs/development/libraries/gmp/6.x.nix
+++ b/pkgs/development/libraries/gmp/6.x.nix
@@ -9,13 +9,16 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-let inherit (lib) optional; in
-
 let self = stdenv.mkDerivation rec {
-  name = "gmp-6.2.1";
-
-  src = fetchurl { # we need to use bz2, others aren't in bootstrapping stdenv
-    urls = [ "mirror://gnu/gmp/${name}.tar.bz2" "ftp://ftp.gmplib.org/pub/${name}/${name}.tar.bz2" ];
+  pname = "gmp";
+  version = "6.2.1";
+
+  src = fetchurl {
+    # we need to use bz2, others aren't in bootstrapping stdenv
+    urls = [
+      "mirror://gnu/gmp/gmp-${version}.tar.bz2"
+      "ftp://ftp.gmplib.org/pub/gmp-${version}/gmp-${version}.tar.bz2"
+    ];
     sha256 = "0z2ddfiwgi0xbf65z4fg4hqqzlhv0cc6hdcswf3c6n21xdmk5sga";
   };
 
@@ -41,12 +44,12 @@ let self = stdenv.mkDerivation rec {
     # ARM optimization flags via /proc/cpuinfo (and is also
     # broken on multicore CPUs). Avoid this impurity.
     "--build=${stdenv.buildPlatform.config}"
-  ] ++ optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
-    ++ optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
+  ] ++ lib.optional (cxx && stdenv.isDarwin) "CPPFLAGS=-fexceptions"
+    ++ lib.optional (stdenv.isDarwin && stdenv.is64bit) "ABI=64"
     # to build a .dll on windows, we need --disable-static + --enable-shared
     # see https://gmplib.org/manual/Notes-for-Particular-Systems.html
-    ++ optional (!withStatic && stdenv.hostPlatform.isWindows) "--disable-static --enable-shared"
-    ++ optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-assembly";
+    ++ lib.optional (!withStatic && stdenv.hostPlatform.isWindows) "--disable-static --enable-shared"
+    ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-assembly";
 
   doCheck = true; # not cross;
 

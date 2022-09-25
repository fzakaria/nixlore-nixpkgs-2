From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtool: improve cross-compilation support
Date: Sun, 25 Sep 2022 11:22:40 +0000
Message-ID: <192878.patch.9e9596dc3c7d@nixpkgs.nixlore.dev>
In-Reply-To: <192878@nixpkgs.nixlore.dev>
References: <192878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192878/commits/9e9596dc3c7d828c9f155ee3e7a214d35db7fe86
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/libtool/libtool2.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index 8625a421af64..9b0e39a31087 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchurl, fetchpatch, autoconf, automake, m4, perl, help2man
 , runtimeShell
+, pkgsHostTarget
 , file
 }:
 
@@ -8,7 +9,13 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+# Using pkgsHostTarget.targetPackages.stdenv.mkDerivation here, because
+# libtool does not support build/host/target as we know it. We have to
+# configure libtool with --host=$target and make sure only the target C
+# compiler is available during the configure, because otherwise libtool will
+# attempt to call the x86 compiler when it is used to cross-compile something.
+
+pkgsHostTarget.targetPackages.stdenv.mkDerivation rec {
   pname = "libtool";
   version = "2.4.7";
 
@@ -74,5 +81,7 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = [ ];
     platforms = platforms.unix;
+    # Actually cross-compiling libtool is broken
+    broken = stdenv.buildPlatform != stdenv.hostPlatform;
   };
 }

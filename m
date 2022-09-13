From: =?utf-8?q?Jos=C3=A9_Albornoz?= <jojo@eljojo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aacgain: 1.9.0 -> 2.0.0 | dgilman fork
Date: Tue, 13 Sep 2022 21:09:03 +0000
Message-ID: <191114.patch.af60d50ecff1@nixpkgs.nixlore.dev>
In-Reply-To: <191114@nixpkgs.nixlore.dev>
References: <191114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191114/commits/af60d50ecff146e38d3937dd6a26664a9ce6b0bd
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored with @klautcomputing
---
 pkgs/applications/audio/aacgain/default.nix | 53 ++++++---------------
 1 file changed, 15 insertions(+), 38 deletions(-)

diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
index 517a53a5fecc..0ac7f407f48e 100644
--- a/pkgs/applications/audio/aacgain/default.nix
+++ b/pkgs/applications/audio/aacgain/default.nix
@@ -1,56 +1,33 @@
-{ lib, stdenv, fetchFromGitLab, fetchpatch }:
+{ lib, pkgs, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "aacgain";
-  version = "1.9.0";
+  version = "2.0.0";
 
-  src = fetchFromGitLab {
-    owner = "mulx";
+  src = fetchFromGitHub {
+    owner = "dgilman";
     repo = "aacgain";
-    rev = "7c29dccd878ade1301710959aeebe87a8f0828f5";
-    sha256 = "07hl432vsscqg01b6wr99qmsj4gbx0i02x4k565432y6zpfmaxm0";
+    rev = "9f9ae95a20197d1072994dbd89672bba2904bdb5";
+    sha256 = "sha256-WqL9rKY4lQD7wQSZizoM3sHNzLIG0E9xZtjw8y7fgmE=";
+    fetchSubmodules = true;
   };
 
-  hardeningDisable = [ "format" ];
-
-  # -Wnarrowing is enabled by default in recent GCC versions,
-  # causing compilation to fail.
-  NIX_CFLAGS_COMPILE = "-Wno-narrowing";
-
-  postPatch = ''
-    (
-      cd mp4v2
-      patch -p0 < ${fetchpatch {
-        name = "fix_missing_ptr_deref.patch";
-        url = "https://aur.archlinux.org/cgit/aur.git/plain/fix_missing_ptr_deref.patch?h=aacgain-cvs&id=e1a19c920f57063e64bab75cb0d8624731f6e3d7";
-        sha256 = "1cq7r005nvmwdjb25z80grcam7jv6k57jnl2bh349mg3ajmslbq9";
-      }}
-    )
-  '';
+  buildInputs = [
+    pkgs.cmake pkgs.autoconf pkgs.automake pkgs.libtool
+  ];
 
   configurePhase = ''
     runHook preConfigure
-    cd mp4v2
-    ./configure
 
-    cd ../faad2
-    ./configure
+    mkdir build
+    cmake -H. -Bbuild
 
-    cd ..
-    ./configure
     runHook postConfigure
   '';
 
   buildPhase = ''
     runHook preBuild
-    cd mp4v2
-    make libmp4v2.la
-
-    cd ../faad2
-    make LDFLAGS=-static
-
-    cd ..
-    make
+    cd build; make
     runHook postBuild
   '';
 
@@ -60,9 +37,9 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "ReplayGain for AAC files";
-    homepage = "https://aacgain.altosdesign.com";
+    homepage = "https://github.com/dgilman/aacgain";
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = [ maintainers.robbinch ];
   };
 }

From: "storvik" <petterstorvik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: enable linkable runtime on aarch64-linux
Date: Sun, 31 Oct 2021 19:14:49 +0000
Message-ID: <144025.patch.2803c765e565@nixpkgs.nixlore.dev>
In-Reply-To: <144025@nixpkgs.nixlore.dev>
References: <144025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144025/commits/2803c765e5654a5d47d65c96c3522400cc25d294
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linkable runtime seems to be working fine on aarch64-linux too.
Also run nixpkgs-fmt on file.
---
 pkgs/development/compilers/sbcl/common.nix | 37 ++++++++++++----------
 1 file changed, 21 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
index d2450315eb59..4dcd99119de6 100644
--- a/pkgs/development/compilers/sbcl/common.nix
+++ b/pkgs/development/compilers/sbcl/common.nix
@@ -1,9 +1,14 @@
 { version, sha256 }:
 
-{ lib, stdenv, fetchurl, fetchpatch, writeText, sbclBootstrap
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, writeText
+, sbclBootstrap
 , sbclBootstrapHost ? "${sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit"
 , threadSupport ? (stdenv.isi686 || stdenv.isx86_64 || "aarch64-linux" == stdenv.hostPlatform.system || "aarch64-darwin" == stdenv.hostPlatform.system)
-, linkableRuntime ? (stdenv.isi686 || stdenv.isx86_64)
+, linkableRuntime ? (stdenv.isi686 || stdenv.isx86_64 || "aarch64-linux" == stdenv.hostPlatform.system)
 , disableImmobileSpace ? false
   # Meant for sbcl used for creating binaries portable to non-NixOS via save-lisp-and-die.
   # Note that the created binaries still need `patchelf --set-interpreter ...`
@@ -21,7 +26,7 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
-  buildInputs = [texinfo];
+  buildInputs = [ texinfo ];
 
   patches = lib.optional
     (lib.versionAtLeast version "2.1.2" && lib.versionOlder version "2.1.8")
@@ -52,19 +57,19 @@ stdenv.mkDerivation rec {
     sed -e '5,$d' -i contrib/sb-simple-streams/*test*.lisp
   ''
   + (if purgeNixReferences
-    then
-      # This is the default location to look for the core; by default in $out/lib/sbcl
-      ''
-        sed 's@^\(#define SBCL_HOME\) .*$@\1 "/no-such-path"@' \
-          -i src/runtime/runtime.c
-      ''
-    else
-      # Fix software version retrieval
-      ''
-        sed -e "s@/bin/uname@$(command -v uname)@g" -i src/code/*-os.lisp \
-          src/code/run-program.lisp
-      ''
-    );
+  then
+  # This is the default location to look for the core; by default in $out/lib/sbcl
+    ''
+      sed 's@^\(#define SBCL_HOME\) .*$@\1 "/no-such-path"@' \
+        -i src/runtime/runtime.c
+    ''
+  else
+  # Fix software version retrieval
+    ''
+      sed -e "s@/bin/uname@$(command -v uname)@g" -i src/code/*-os.lisp \
+        src/code/run-program.lisp
+    ''
+  );
 
 
   preBuild = ''

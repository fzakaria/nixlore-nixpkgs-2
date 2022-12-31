From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] urbit: clean up dep libs
Date: Sat, 31 Dec 2022 11:16:55 +0000
Message-ID: <208483.patch.87515522ba1b@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/87515522ba1be4f17e4dd9cf90e28b430805631b
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 56 ++++++++++++++++++++-----------------
 pkgs/misc/urbit/urbit.nix   | 11 ++++----
 2 files changed, 37 insertions(+), 30 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 2ff178ad2f85..e4989ad53e5d 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -1,66 +1,72 @@
-{
-  pkgs,
-  callPackage,
-  fetchFromGitHub,
-  curlMinimal,
-  openssl,
-  zlib,
-  lib,
-  stdenv,
+{ lib
+, callPackage
+, fetchFromGitHub
+, curlMinimal
+, openssl
+, h2o
+, libsigsegv
+, lmdb
+, zlib
+, stdenv
 }: let
-  fetchGitHubLFS = callPackage ./fetch-github-lfs.nix {};
+
   urbit-src = fetchFromGitHub {
     owner = "urbit";
     repo = "urbit";
     rev = "urbit-v1.15";
     hash = "sha256-YHl4aPJglUIQ6mrLWSUU7gNJn9DjeCwNBCCUkDfX2iw=";
   };
+
+  fetchGitHubLFS = callPackage ./fetch-github-lfs.nix {};
+
   sources = callPackage ./sources.nix {};
+
   ca-bundle = callPackage ./ca-bundle.nix {};
+
   ent = callPackage ./ent.nix {
     inherit urbit-src;
   };
+
   libaes_siv = callPackage ./libaes_siv {
     inherit sources;
   };
+
   murmur3 = callPackage ./murmur3.nix {
     inherit sources;
   };
+
   ivory-header = callPackage ./ivory-header.nix {
     inherit urbit-src;
     inherit fetchGitHubLFS;
   };
+
   softfloat3 = callPackage ./softfloat3.nix {
     inherit sources;
   };
-  optionalList = xs: if xs == null then [ ] else xs;
-  curlUrbit = curlMinimal.override {
-    http2Support = false;
-    scpSupport = false;
-    gssSupport = false;
-    ldapSupport = false;
-    brotliSupport = false;
-  };
-  h2o = pkgs.h2o.overrideAttrs (_attrs: {
+
+  h2o-stable = h2o.overrideAttrs (_attrs: {
     version = sources.h2o.rev;
     src = sources.h2o;
     outputs = [ "out" "dev" "lib" ];
     meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
   });
-  libsigsegv = pkgs.libsigsegv.overrideAttrs (attrs: {
-    patches = optionalList attrs.patches ++ [
+
+  libsigsegv_patched = libsigsegv.overrideAttrs (attrs: {
+    patches = (lib.lists.optionals (attrs.patches != null) attrs.patches) ++ [
       ./libsigsegv/disable-stackvma_fault-linux-arm.patch
       ./libsigsegv/disable-stackvma_fault-linux-i386.patch
     ];
   });
-  lmdb = pkgs.lmdb.overrideAttrs (attrs: {
+
+  lmdb_patched = lmdb.overrideAttrs (attrs: {
     patches =
-      optionalList attrs.patches ++ lib.optional stdenv.isDarwin [
-        ./pkgs/lmdb/darwin-fsync.patch
+      attrs.patches or [] ++ lib.optionals stdenv.isDarwin [
+        ./lmdb/darwin-fsync.patch
       ];
   });
+
   urbit = callPackage ./urbit.nix {
-    inherit urbit-src libsigsegv curlUrbit h2o lmdb;
+    inherit urbit-src libsigsegv_patched curlMinimal h2o-stable lmdb_patched;
     inherit ent ca-bundle ivory-header murmur3 softfloat3 urcrypt;
   };
   urcrypt = callPackage ./urcrypt.nix {
diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index 13c89f486233..af030d42d901 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, coreutils, pkgconfig                      # build/env
 , cacert, ca-bundle, ivory-header                        # codegen
-, curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb      # libs
+, curlMinimal, ent, gmp, h2o-stable                      # libs
+, libsigsegv_patched, libuv, lmdb_patched                #
 , murmur3, openssl, softfloat3                           #
 , urcrypt, zlib                                          #
 , doCheck                ? true                          # opts
@@ -30,14 +31,14 @@ in stdenv.mkDerivation {
   buildInputs = [
     cacert
     ca-bundle
-    curlUrbit
+    curlMinimal
     ent
     gmp
-    h2o
+    h2o-stable
     ivory-header
-    libsigsegv
+    libsigsegv_patched
     libuv
-    lmdb
+    lmdb_patched
     murmur3
     openssl
     softfloat3

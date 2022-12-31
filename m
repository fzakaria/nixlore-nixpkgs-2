From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] urbit: resolve multiple reviewer comments
Date: Sat, 31 Dec 2022 11:16:58 +0000
Message-ID: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/8d95edc2aaf027d5c65f8ab4f0f2ab9bcac7c351
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix          |  2 +-
 pkgs/misc/urbit/fetch-github-lfs.nix |  3 --
 pkgs/misc/urbit/ivory-header.nix     |  3 +-
 pkgs/misc/urbit/urbit.nix            | 50 +++++++++++++++++-----------
 4 files changed, 32 insertions(+), 26 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index f076272b4d00..c5609646b441 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -48,7 +48,7 @@
         sha256 = "0qni676wqvxx0sl0pw9j0ph7zf2krrzqc1zwj73mgpdnsr8rsib7";
       };
       outputs = [ "out" "dev" "lib" ];
-      meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      meta.platforms = lib.platforms.unix;
     });
 
     libsigsegv_patched = libsigsegv.overrideAttrs (oldAttrs: {
diff --git a/pkgs/misc/urbit/fetch-github-lfs.nix b/pkgs/misc/urbit/fetch-github-lfs.nix
index 5f82a7b1d55d..2e39e327d051 100644
--- a/pkgs/misc/urbit/fetch-github-lfs.nix
+++ b/pkgs/misc/urbit/fetch-github-lfs.nix
@@ -5,9 +5,6 @@
 # get `is not allowed to refer to a store path` errors.
 , name ? baseNameOf src, owner ? "urbit", repo ? "urbit"
 , preferLocalBuild ? true }:
-
-assert builtins.isPath src;
-
 let
 
   # Parse the first 7 characters of the supplied `src` path for the required
diff --git a/pkgs/misc/urbit/ivory-header.nix b/pkgs/misc/urbit/ivory-header.nix
index 52a1803b8246..4e0ff24783c2 100644
--- a/pkgs/misc/urbit/ivory-header.nix
+++ b/pkgs/misc/urbit/ivory-header.nix
@@ -4,8 +4,7 @@
 , xxd
 }: let
   lfs = fetchGitHubLFS {
-    src = /.
-      + builtins.unsafeDiscardStringContext "${urbit-src}/bin/ivory.pill";
+    src = "${urbit-src}/bin/ivory.pill";
   };
 in runCommandLocal "ivory-header" {} ''
     mkdir -p $out/include
diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index af030d42d901..318b04b6d1a9 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -1,15 +1,24 @@
-{ lib, stdenv, coreutils, pkgconfig                      # build/env
-, cacert, ca-bundle, ivory-header                        # codegen
-, curlMinimal, ent, gmp, h2o-stable                      # libs
-, libsigsegv_patched, libuv, lmdb_patched                #
-, murmur3, openssl, softfloat3                           #
-, urcrypt, zlib                                          #
-, doCheck                ? true                          # opts
-, enableParallelBuilding ? true
-, dontStrip              ? true
-, urbit-src }:
-
-let
+{ lib
+, stdenv
+, coreutils
+, pkg-config
+, cacert
+, ca-bundle
+, ivory-header
+, curlMinimal
+, ent
+, gmp
+, h2o-stable
+, libsigsegv_patched
+, libuv
+, lmdb_patched
+, murmur3
+, openssl
+, softfloat3
+, urcrypt
+, zlib
+, urbit-src
+}:let
 
   src = lib.cleanSource "${urbit-src}/pkg/urbit";
 
@@ -26,7 +35,7 @@ in stdenv.mkDerivation {
 
   pname = "urbit";
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     cacert
@@ -46,11 +55,6 @@ in stdenv.mkDerivation {
     zlib
   ];
 
-  # Ensure any `/usr/bin/env bash` shebang is patched.
-  postPatch = ''
-    patchShebangs ./configure
-  '';
-
   checkTarget = "test";
 
   installPhase = ''
@@ -67,13 +71,19 @@ in stdenv.mkDerivation {
   CPU_DEBUG = false;
   EVENT_TIME_DEBUG = false;
 
-  inherit enableParallelBuilding doCheck dontStrip;
+  enableParallelBuilding = true;
+  doCheck = true;
+
+  # Ensure any `/usr/bin/env bash` shebang is patched.
+  postPatch = ''
+    patchShebangs ./configure
+  '';
 
   meta = {
     description = "An operating function";
     homepage = "https://urbit.org";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.uningan ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = lib.platforms.unix;
   };
 }

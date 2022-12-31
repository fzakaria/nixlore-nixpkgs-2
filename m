From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] urbit: clean up static build options
Date: Sat, 31 Dec 2022 11:16:52 +0000
Message-ID: <208483.patch.afcbbb1f1d84@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/afcbbb1f1d842625638cb7dd56d62bf3de4ac2a4
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/default.nix | 10 ++++------
 pkgs/misc/urbit/urbit.nix   | 21 +++++++--------------
 pkgs/misc/urbit/urcrypt.nix | 10 +++-------
 3 files changed, 14 insertions(+), 27 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index 0a5fc71cf514..2ff178ad2f85 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -30,7 +30,6 @@
     inherit urbit-src;
     inherit fetchGitHubLFS;
   };
-  openssl-static-osx = openssl;
   softfloat3 = callPackage ./softfloat3.nix {
     inherit sources;
   };
@@ -60,13 +59,12 @@
         ./pkgs/lmdb/darwin-fsync.patch
       ];
   });
-  zlib-static-osx = zlib;
   urbit = callPackage ./urbit.nix {
-    inherit urbit-src libsigsegv curlUrbit zlib-static-osx h2o lmdb;
-    inherit ent openssl-static-osx ca-bundle ivory-header murmur3 softfloat3 urcrypt;
+    inherit urbit-src libsigsegv curlUrbit h2o lmdb;
+    inherit ent ca-bundle ivory-header murmur3 softfloat3 urcrypt;
   };
   urcrypt = callPackage ./urcrypt.nix {
     inherit urbit-src;
-    inherit openssl-static-osx libaes_siv;
-  }; #TODO enableStatic
+    inherit libaes_siv;
+  };
 in urbit
diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index 091815debcd7..2f841be45524 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -1,11 +1,9 @@
 { lib, stdenv, coreutils, pkgconfig                      # build/env
 , cacert, ca-bundle, ivory-header                        # codegen
 , curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb      # libs
-, murmur3, openssl, openssl-static-osx, softfloat3       #
-, urcrypt, zlib, zlib-static-osx                         #
-, enableStatic           ? stdenv.hostPlatform.isStatic  # opts
-, verePace               ? ""
-, doCheck                ? true
+, murmur3, openssl, softfloat3                           #
+, urcrypt, zlib                                          #
+, doCheck                ? true                          # opts
 , enableParallelBuilding ? true
 , dontStrip              ? true
 , urbit-src }:
@@ -25,7 +23,7 @@ let
 in stdenv.mkDerivation {
   inherit src version;
 
-  pname = "urbit" + lib.optionalString enableStatic "-static";
+  pname = "urbit";
 
   nativeBuildInputs = [ pkgconfig ];
 
@@ -41,10 +39,10 @@ in stdenv.mkDerivation {
     libuv
     lmdb
     murmur3
-    (if stdenv.isDarwin && enableStatic then openssl-static-osx else openssl)
+    openssl
     softfloat3
     urcrypt
-    (if stdenv.isDarwin && enableStatic then zlib-static-osx else zlib)
+    zlib
   ];
 
   # Ensure any `/usr/bin/env bash` shebang is patched.
@@ -59,11 +57,7 @@ in stdenv.mkDerivation {
     cp ./build/urbit $out/bin/urbit
   '';
 
-  dontDisableStatic = enableStatic;
-
-  configureFlags = if enableStatic
-    then [ "--disable-shared" "--enable-static" ]
-    else [];
+  dontDisableStatic = false;
 
   # CFLAGS = oFlags ++ [ "-Werror" ];
   CFLAGS = oFlags ++ [ "" ];
@@ -71,7 +65,6 @@ in stdenv.mkDerivation {
   MEMORY_DEBUG = false;
   CPU_DEBUG = false;
   EVENT_TIME_DEBUG = false;
-  VERE_PACE = if enableStatic then verePace else "";
 
   inherit enableParallelBuilding doCheck dontStrip;
 
diff --git a/pkgs/misc/urbit/urcrypt.nix b/pkgs/misc/urbit/urcrypt.nix
index 3c6c4f366c74..d4d4624c82e0 100644
--- a/pkgs/misc/urbit/urcrypt.nix
+++ b/pkgs/misc/urbit/urcrypt.nix
@@ -1,17 +1,13 @@
 { urbit-src, stdenv, autoreconfHook, pkgconfig
-, libaes_siv, openssl, openssl-static-osx, secp256k1
-, enableStatic ? stdenv.hostPlatform.isStatic }:
+, libaes_siv, openssl, secp256k1
+}:
 
 stdenv.mkDerivation rec {
   name = "urcrypt";
   src  = "${urbit-src}/pkg/urcrypt";
 
   # XX why are these required for darwin?
-  dontDisableStatic = enableStatic;
-
-  configureFlags = if enableStatic
-    then [ "--disable-shared" "--enable-static" ]
-    else [];
+  dontDisableStatic = false;
 
   nativeBuildInputs =
     [ autoreconfHook pkgconfig ];

From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] urbit: clean up debug build options
Date: Sat, 31 Dec 2022 11:16:51 +0000
Message-ID: <208483.patch.9da7de7406fa@nixpkgs.nixlore.dev>
In-Reply-To: <208483@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483/commits/9da7de7406fa24e06e472da38b4af12d2f8bd920
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/urbit/urbit.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
index 7d07c3c5a1ff..091815debcd7 100644
--- a/pkgs/misc/urbit/urbit.nix
+++ b/pkgs/misc/urbit/urbit.nix
@@ -1,10 +1,9 @@
 { lib, stdenv, coreutils, pkgconfig                      # build/env
-, cacert, ca-bundle, ivory                               # codegen
+, cacert, ca-bundle, ivory-header                        # codegen
 , curlUrbit, ent, gmp, h2o, libsigsegv, libuv, lmdb      # libs
 , murmur3, openssl, openssl-static-osx, softfloat3       #
 , urcrypt, zlib, zlib-static-osx                         #
 , enableStatic           ? stdenv.hostPlatform.isStatic  # opts
-, enableDebug            ? false
 , verePace               ? ""
 , doCheck                ? true
 , enableParallelBuilding ? true
@@ -20,14 +19,13 @@ let
   # See https://github.com/urbit/urbit/issues/5561
   oFlags =
     if stdenv.isDarwin
-    then (if enableDebug then [ "-O0" "-g" ] else [ "-O3" ])
-    else [ (if enableDebug then "-O0" else "-O3") "-g" ];
+    then [ "-O3" ]
+    else [ "-O3" "-g" ];
 
 in stdenv.mkDerivation {
   inherit src version;
 
-  pname = "urbit" + lib.optionalString enableDebug "-debug"
-    + lib.optionalString enableStatic "-static";
+  pname = "urbit" + lib.optionalString enableStatic "-static";
 
   nativeBuildInputs = [ pkgconfig ];
 
@@ -67,17 +65,14 @@ in stdenv.mkDerivation {
     then [ "--disable-shared" "--enable-static" ]
     else [];
 
-  # CFLAGS = oFlags ++ lib.optionals (!enableDebug) [ "-Werror" ];
-  CFLAGS = oFlags ++ lib.optionals (!enableDebug) [ "" ];
+  # CFLAGS = oFlags ++ [ "-Werror" ];
+  CFLAGS = oFlags ++ [ "" ];
 
-  MEMORY_DEBUG = enableDebug;
-  CPU_DEBUG = enableDebug;
+  MEMORY_DEBUG = false;
+  CPU_DEBUG = false;
   EVENT_TIME_DEBUG = false;
   VERE_PACE = if enableStatic then verePace else "";
 
-  # See https://github.com/NixOS/nixpkgs/issues/18995
-  hardeningDisable = lib.optionals enableDebug [ "all" ];
-
   inherit enableParallelBuilding doCheck dontStrip;
 
   meta = with lib; {
@@ -86,7 +81,5 @@ in stdenv.mkDerivation {
     license = licenses.mit;
     maintainers = with maintainers; [ uningan ];
     platforms = with platforms; linux;
-    debug = enableDebug;
-    arguments = lib.optionals enableDebug [ "-g" ];
   };
 }

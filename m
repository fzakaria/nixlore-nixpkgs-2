From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/35] openssl: use correct platform libary extension
Date: Mon, 25 Oct 2021 13:44:46 +0000
Message-ID: <142860.patch.ff42ffb60101@nixpkgs.nixlore.dev>
In-Reply-To: <142860@nixpkgs.nixlore.dev>
References: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860/commits/ff42ffb6010180f32623922b067f0f842014c439
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/chacha.nix  | 2 +-
 pkgs/development/libraries/openssl/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/chacha.nix b/pkgs/development/libraries/openssl/chacha.nix
index bae3e53f441f..6891befb51dd 100644
--- a/pkgs/development/libraries/openssl/chacha.nix
+++ b/pkgs/development/libraries/openssl/chacha.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
   postInstall = ''
     # If we're building dynamic libraries, then don't install static
     # libraries.
-    if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then
+    if [ -n "$(echo $out/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
         rm "$out/lib/"*.a
     fi
 
diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index ceca7fa636f1..1be6ea7eb355 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -130,7 +130,7 @@ let
     lib.optionalString (!static) ''
       # If we're building dynamic libraries, then don't install static
       # libraries.
-      if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then
+      if [ -n "$(echo $out/lib/*.${stdenv.hostPlatform.extensions.sharedLibrary})" ]; then
           rm "$out/lib/"*.a
       fi
     '' + lib.optionalString (!stdenv.hostPlatform.isWindows)

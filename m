From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-unwrapped: add darwin.Security build input
Date: Mon, 20 Mar 2023 19:36:42 +0000
Message-ID: <222243.patch.09fbc9f535b8@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243/commits/09fbc9f535b8daf9fc11344851c3cd70f0139a90
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix build failure on darwin:
    https://hydra.nixos.org/log/765wp23v4iynkn9i0cgmjpzh2jv7rkgl-nim-unwrapped-1.6.12.drv

    Hint:  [Link]
    ld: framework not found Security
    clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
---
 pkgs/development/compilers/nim/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 318a7ac34052..c5bcf52cecae 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -3,7 +3,7 @@
 
 { lib, callPackage, buildPackages, stdenv, fetchurl, fetchgit, fetchFromGitHub
 , makeWrapper, openssl, pcre, readline, boehmgc, sqlite, nim-unwrapped
-, nimble-unwrapped }:
+, nimble-unwrapped, darwin }:
 
 let
   parseCpu = platform:
@@ -94,7 +94,8 @@ in {
       hash = "sha256-rO8LCrdzYE1Nc5S2hRntt0+zD0aRIpSyi8J+DHtLTcI=";
     };
 
-    buildInputs = [ boehmgc openssl pcre readline sqlite ];
+    buildInputs = [ boehmgc openssl pcre readline sqlite ]
+      ++ lib.optionals stdenv.isDarwin [ darwin.Security ];
 
     patches = [
       ./NIM_CONFIG_DIR.patch
@@ -268,10 +269,12 @@ in {
         }/bin"
         # Used by nim-gdb
 
-        "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ openssl pcre ]}"
+        "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ openssl pcre ]
+          ++ lib.optionals stdenv.isDarwin [ darwin.Security ]) }"
         # These libraries may be referred to by the standard library.
         # This is broken for cross-compilation because the package
         # set will be shifted back by nativeBuildInputs.
+        # `LD_LIBRARY_PATH` is also used as propagatedBuildInputs.
 
         "--set NIM_CONFIG_PATH ${placeholder "out"}/etc/nim"
         # Use the custom configuration

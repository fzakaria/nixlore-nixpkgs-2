From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/24] haxePackages.hxcpp: 4.1.15 -> 4.2.1
Date: Thu, 10 Mar 2022 17:34:08 +0000
Message-ID: <163583.patch.efb3314026e6@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583/commits/efb3314026e6b687df8604c8314b793ee0551dcd
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index a7029a571683..e428b9ffd6be 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchzip, fetchFromGitHub, haxe, neko, jdk, mono }:
+{ stdenv, lib, fetchzip, fetchFromGitHub, writeText, haxe, neko, jdk, mono }:
 
 let
   withCommas = lib.replaceStrings [ "." ] [ "," ];
@@ -89,8 +89,8 @@ in
 
   hxcpp = buildHaxeLib rec {
     libname = "hxcpp";
-    version = "4.1.15";
-    sha256 = "1ybxcvwi4655563fjjgy6xv5c78grjxzadmi3l1ghds48k1rh50p";
+    version = "4.2.1";
+    sha256 = "10ijb8wiflh46bg30gihg7fyxpcf26gibifmq5ylx0fam4r51lhp";
     postFixup = ''
       for f in $out/lib/haxe/${withCommas libname}/${withCommas version}/{,project/libs/nekoapi/}bin/Linux{,64}/*; do
         chmod +w "$f"
@@ -98,6 +98,13 @@ in
         patchelf --set-rpath ${ lib.makeLibraryPath [ stdenv.cc.cc ] }  "$f" || true
       done
     '';
+    setupHook = writeText "setup-hook.sh" ''
+      if [ "$\{enableParallelBuilding-}" ]; then
+        export HXCPP_COMPILE_THREADS=$NIX_BUILD_CORES
+      else
+        export HXCPP_COMPILE_THREADS=1
+      fi
+    '';
     meta.description = "Runtime support library for the Haxe C++ backend";
   };
 

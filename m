From: "Ricardo M. Correia" <rcorreia@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: allow disabling standard malloc override
Date: Sun, 24 Apr 2022 03:18:42 +0000
Message-ID: <170042.patch.d1e56f87c89b@nixpkgs.nixlore.dev>
In-Reply-To: <170042@nixpkgs.nixlore.dev>
References: <170042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170042/commits/d1e56f87c89b6235f06a069586609edd22fc7af8
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mimalloc/default.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/mimalloc/default.nix b/pkgs/development/libraries/mimalloc/default.nix
index e0e1421c476e..448a96b7ea39 100644
--- a/pkgs/development/libraries/mimalloc/default.nix
+++ b/pkgs/development/libraries/mimalloc/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv, fetchFromGitHub, cmake, ninja
 , secureBuild ? false
+, overrideMalloc ? true
 }:
 
 let
@@ -24,11 +25,14 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [ cmake ninja ];
-  cmakeFlags = [ "-DMI_INSTALL_TOPLEVEL=ON" ]
-    ++ lib.optionals secureBuild [ "-DMI_SECURE=ON" ]
-    ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" ]
-    ++ lib.optionals (!doCheck) [ "-DMI_BUILD_TESTS=OFF" ]
-  ;
+
+  cmakeFlags = [
+    (lib.cmakeBool "MI_INSTALL_TOPLEVEL" true)
+    (lib.cmakeBool "MI_OVERRIDE" overrideMalloc)
+    (lib.cmakeBool "MI_SECURE" secureBuild)
+    (lib.cmakeBool "MI_BUILD_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "MI_BUILD_TESTS" (!stdenv.hostPlatform.isStatic))
+  ];
 
   postInstall = let
     rel = lib.versions.majorMinor version;
@@ -41,8 +45,10 @@ stdenv.mkDerivation rec {
     find $dev $out -type f
   '' + (lib.optionalString secureBuild ''
     # pretend we're normal mimalloc
+    ${lib.optionalString (!stdenv.hostPlatform.isStatic) ''
     ln -sfv $out/lib/libmimalloc-secure${suffix} $out/lib/libmimalloc${suffix}
     ln -sfv $out/lib/libmimalloc-secure${suffix} $out/lib/libmimalloc${soext}
+    ''}
     ln -sfv $out/lib/libmimalloc-secure.a $out/lib/libmimalloc.a
     ln -sfv $out/lib/mimalloc-secure.o $out/lib/mimalloc.o
   '');

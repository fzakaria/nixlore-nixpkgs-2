From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] petsc: restrict patchSheBang; use configureScript
Date: Thu, 01 Jul 2021 08:17:11 +0000
Message-ID: <128856.patch.27b512299f1a@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/27b512299f1a9e5e1fb5801d195f9cb98e75dc73
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script can be called with python via configureScript.
This leaves only ./lib/petsc/bin to be patched.
---
 pkgs/development/libraries/science/math/petsc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 8cea4026d9eb..e72b2912f4d6 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     export FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
-    patchShebangs .
+    patchShebangs ./lib/petsc/bin
     configureFlagsArray=(
       $configureFlagsArray
       ${if !mpiSupport then ''
@@ -71,6 +71,7 @@ stdenv.mkDerivation rec {
       "--with-lapack=1"
     )
   '';
+  configureScript = "python ./configure";
 
   enableParallelBuilding = true;
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

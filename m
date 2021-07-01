From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] petsc: do not build with p4est on darwin
Date: Thu, 01 Jul 2021 08:17:09 +0000
Message-ID: <128856.patch.c99a5b9a60ae@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/c99a5b9a60ae5c5204a3f41f5d65b642093d1b82
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/petsc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index 87689ddb827c..8cea4026d9eb 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   mpiSupport = !withp4est || p4est.mpiSupport;
-  withp4est = !stdenv.isAarch64 && petsc-withp4est;
+  withp4est = !(stdenv.isAarch64 || stdenv.isDarwin) && petsc-withp4est;
 
   nativeBuildInputs = [ python gfortran ];
   buildInputs = [ blas lapack ]

From: "Carsten Burstedde" <burstedde@ins.uni-bonn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] petsc: build with p4est for all platforms
Date: Thu, 01 Jul 2021 08:17:13 +0000
Message-ID: <128856.patch.80697bfb8e32@nixpkgs.nixlore.dev>
In-Reply-To: <128856@nixpkgs.nixlore.dev>
References: <128856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128856/commits/80697bfb8e32b9169ee6db4079dff88da733c0f9
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent master updates make p4est build on aarch64 and darwin.
Undo their deactivation in the petsc build.
---
 pkgs/development/libraries/science/math/petsc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/petsc/default.nix b/pkgs/development/libraries/science/math/petsc/default.nix
index e72b2912f4d6..3fed81fa34a4 100644
--- a/pkgs/development/libraries/science/math/petsc/default.nix
+++ b/pkgs/development/libraries/science/math/petsc/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   };
 
   mpiSupport = !withp4est || p4est.mpiSupport;
-  withp4est = !(stdenv.isAarch64 || stdenv.isDarwin) && petsc-withp4est;
+  withp4est = petsc-withp4est;
 
   nativeBuildInputs = [ python gfortran ];
   buildInputs = [ blas lapack ]

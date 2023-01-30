From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/61] flashlight 0.3.2 fix deps: cudatoolkit
Date: Mon, 30 Jan 2023 10:02:03 +0000
Message-ID: <213532.patch.be4330cd6099@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/be4330cd60990e88e99d9ef777393844f94596c6
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/flashlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index 591b2ca25404..26498ee6b2e4 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -9,7 +9,7 @@
 , oneDNN
 , mkl
 , mpi
-, cudaPackages # optional cuda backend
+, cudatoolkit
 , opencl ? null # optional opencl backend. opencl requires special hardware
 }:
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     oneDNN
     mkl
     mpi
-    cudaPackages.cuda_nvcc
+    cudatoolkit
     opencl
   ];
 

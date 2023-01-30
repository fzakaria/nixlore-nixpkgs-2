From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] flashlight remove opencl
Date: Mon, 30 Jan 2023 10:02:00 +0000
Message-ID: <213532.patch.b321210d9ea4@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/b321210d9ea4b2e1ec063069cdd77d9f045ea765
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/flashlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index b97ffdb8b3dd..e6c9810e786d 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -9,8 +9,8 @@
 , oneDNN
 , mkl
 , mpi
-, opencl-clang
 , cudaPackages
+, opencl ? null # opencl requires special hardware
 }:
 
 stdenv.mkDerivation rec {
@@ -36,8 +36,8 @@ stdenv.mkDerivation rec {
     oneDNN
     mkl
     mpi
-    opencl-clang
     cudaPackages.cudnn
+    opencl
   ];
 
   # workaround for https://github.com/NixOS/nixpkgs/issues/213585

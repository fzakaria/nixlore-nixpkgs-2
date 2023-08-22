From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] arrayfire: use cudaPackages.cuda_cccl instead of manually cloning cub
Date: Tue, 22 Aug 2023 12:06:00 +0000
Message-ID: <250753.patch.1519be1234dc@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753/commits/1519be1234dc63424f8a41b058c06043bbc233bf
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/arrayfire/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
index 5c52a43e48782..a52166167b812 100644
--- a/pkgs/development/libraries/arrayfire/default.nix
+++ b/pkgs/development/libraries/arrayfire/default.nix
@@ -77,12 +77,6 @@ stdenv.mkDerivation rec {
     rev = "a5f533d7b864a4d8f0dd7c9aaad5ff06018c4867";
     sha256 = "sha256-AWzhsrDXyZrQN2bd0Ng/XlE8v02x7QWTiFTyaAuRXSw=";
   };
-  cub = fetchFromGitHub {
-    owner = "NVIDIA";
-    repo = "cub";
-    rev = "1.10.0";
-    sha256 = "sha256-JyyNaTrtoSGiMP7tVUu9lFL07lyfJzRTVtx8yGy6/BI=";
-  };
   spdlog = fetchFromGitHub {
     owner = "gabime";
     repo = "spdlog";
@@ -119,7 +113,6 @@ stdenv.mkDerivation rec {
     cp -R --no-preserve=mode,ownership ${test-data}/* ./extern/af_test_data-src/
     cp -R --no-preserve=mode,ownership ${clfft}/* ./extern/ocl_clfft-src/
     cp -R --no-preserve=mode,ownership ${clblast}/* ./extern/ocl_clblast-src/
-    cp -R --no-preserve=mode,ownership ${cub}/* ./extern/nv_cub-src/
     cp -R --no-preserve=mode,ownership ${spdlog}/* ./extern/spdlog-src/
 
     substituteInPlace src/api/unified/symbol_manager.cpp \
@@ -168,6 +161,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals withCuda [
     cudaPackages.cudatoolkit
     cudaPackages.cudnn
+    cudaPackages.cuda_cccl
   ]
   ++ lib.optionals withOpenCL [
     mesa

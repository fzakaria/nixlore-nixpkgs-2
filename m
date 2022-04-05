From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] opensubdiv: fix cmake failing to find clew
Date: Tue, 05 Apr 2022 01:32:09 +0000
Message-ID: <167259.patch.03a34fe2112a@nixpkgs.nixlore.dev>
In-Reply-To: <167259@nixpkgs.nixlore.dev>
References: <167259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167259/commits/03a34fe2112a1fa3e07f5876243acf4618bc230f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opensubdiv/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
index 83eb77b603c5..3fe7bf77ad3a 100644
--- a/pkgs/development/libraries/opensubdiv/default.nix
+++ b/pkgs/development/libraries/opensubdiv/default.nix
@@ -1,5 +1,6 @@
 { config, lib, stdenv, fetchFromGitHub, cmake, pkg-config, xorg, libGLU
 , libGL, glew, ocl-icd, python3
+, clew
 , cudaSupport ? config.cudaSupport or false, cudatoolkit
 , darwin
 }:
@@ -36,6 +37,8 @@ stdenv.mkDerivation rec {
     ] ++ lib.optionals (!stdenv.isDarwin) [
       "-DGLEW_INCLUDE_DIR=${glew.dev}/include"
       "-DGLEW_LIBRARY=${glew.dev}/lib"
+      "-DCLEW_INCLUDE_DIR=${clew}/include"
+      "-DCLEW_LIBRARY=${clew}"
     ] ++ lib.optionals cudaSupport [
       "-DOSD_CUDA_NVCC_FLAGS=--gpu-architecture=compute_30"
       "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"

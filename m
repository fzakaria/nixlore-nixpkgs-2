From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] rocblas: remove ? null from inputs
Date: Sun, 27 Nov 2022 20:42:00 +0000
Message-ID: <203335.patch.063d622c55a2@nixpkgs.nixlore.dev>
In-Reply-To: <203335@nixpkgs.nixlore.dev>
References: <203335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203335/commits/063d622c55a23a1e23b8cc431a8bf28369598929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/rocblas/default.nix | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/rocblas/default.nix b/pkgs/development/libraries/rocblas/default.nix
index 6664f8b1a770..690d59049415 100644
--- a/pkgs/development/libraries/rocblas/default.nix
+++ b/pkgs/development/libraries/rocblas/default.nix
@@ -10,13 +10,13 @@
 , rocm-comgr
 , hip
 , python3
-, tensile ? null
-, msgpack ? null
-, libxml2 ? null
-, llvm ? null
-, python3Packages ? null
-, gtest ? null
-, gfortran ? null
+, tensile
+, msgpack
+, libxml2
+, llvm
+, python3Packages
+, gtest
+, gfortran
 , buildTensile ? true
 , buildTests ? false
 , buildBenchmarks ? false
@@ -28,14 +28,6 @@
 , gpuTargets ? [ "all" ]
 }:
 
-assert buildTensile -> tensile != null;
-assert buildTensile -> msgpack != null;
-assert buildTensile -> libxml2 != null;
-assert buildTensile -> llvm != null;
-assert buildTensile -> python3Packages != null;
-assert buildTests -> gtest != null;
-assert buildTests -> gfortran != null;
-
 # Tests and benchmarks are a can of worms that I will tackle in a different PR
 # It involves completely rewriting the amd-blis derivation
 assert buildTests == false;

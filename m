From: "Connor Baker" <connorbaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: fix for cuda_profiler_api.h for CUDA 11.8+
Date: Thu, 02 Mar 2023 16:25:27 +0000
Message-ID: <219200.patch.7018cf78c618@nixpkgs.nixlore.dev>
In-Reply-To: <219200@nixpkgs.nixlore.dev>
References: <219200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219200/commits/7018cf78c618e0a8ec4369c587319f51cb7b19b0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/magma/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index c997fcc09013..6ab68e297c2c 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -95,7 +95,10 @@ let
       cuda_cudart # cuda_runtime.h
       libcublas
       libcusparse
+    ] ++ lists.optionals (strings.versionOlder cudaVersion "11.8") [
       cuda_nvprof # <cuda_profiler_api.h>
+    ] ++ lists.optionals (strings.versionAtLeast cudaVersion "11.8") [
+      cuda_profiler_api # <cuda_profiler_api.h>
     ];
   };
 in

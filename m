From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] faiss: use cuda_profiler_api
Date: Tue, 12 Apr 2022 14:49:55 +0000
Message-ID: <168380.patch.896c77f9dbd5@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380/commits/896c77f9dbd5b77ddb498b3573a1722f3a73bc32
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...which is now, since cuda 11.8,  separate from cuda_nvprof
---
 pkgs/development/libraries/science/math/faiss/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 7ffd8f947e48..2a6f144d862f 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -42,11 +42,14 @@ let
       cuda_cudart # cuda_runtime.h
       libcublas
       libcurand
-      cuda_nvprof # cuda_profiler_api.h
     ] ++ lib.optionals useThrustSourceBuild [
       nvidia-thrust
     ] ++ lib.optionals (!useThrustSourceBuild) [
       cuda_cccl
+    ] ++ lib.optionals (cudaPackages ? cuda_profiler_api) [
+      cuda_profiler_api # cuda_profiler_api.h
+    ] ++ lib.optionals (!(cudaPackages ? cuda_profiler_api)) [
+      cuda_nvprof # cuda_profiler_api.h
     ];
   };
 in

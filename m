From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] xmrig-cuda: remove unused cmakeFlags
Date: Wed, 05 Apr 2023 18:07:00 +0000
Message-ID: <224848.patch.77244454907e@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/77244454907ec4ef2cfd0a9262af0b35235c1e8f
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
index 72bc4527d8d6..66e9dd5b70a3 100644
--- a/pkgs/applications/misc/xmrig/xmrig-cuda.nix
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -42,10 +42,10 @@ backendStdenv.mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DWITH_CUDA=ON"
-    "-DWITH_NVML=ON"
-    "-DCUDA_LIB=${cuda_cudart}/lib/stubs/libcuda.so"
     "-DCUDA_ARCH=${CUDA_ARCH}"
+    "-DCUDA_LIB=${cuda_cudart}/lib/stubs/libcuda.so"
+    "-DLIBNVRTC_LIBRARY_DIR=${cuda_nvrtc}/lib"
+    "-DCUDA_NVRTC_LIB=${cuda_nvrtc}/lib/libnvrtc.so"
   ];
 
   installPhase = ''

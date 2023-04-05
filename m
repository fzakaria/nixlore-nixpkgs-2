From: "Dmitriy Nikiforov" <tuningiposadka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] xmrig-cuda: init at 6.17.0
Date: Wed, 05 Apr 2023 18:06:55 +0000
Message-ID: <224848.patch.d3bfa8a3b1d7@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848/commits/d3bfa8a3b1d7597613cee4d841c4d46c6342512b
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/xmrig-cuda.nix | 46 +++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/applications/misc/xmrig/xmrig-cuda.nix

diff --git a/pkgs/applications/misc/xmrig/xmrig-cuda.nix b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
new file mode 100644
index 000000000000..e14aad9cbace
--- /dev/null
+++ b/pkgs/applications/misc/xmrig/xmrig-cuda.nix
@@ -0,0 +1,46 @@
+{ stdenv
+, autoAddOpenGLRunpathHook
+, fetchFromGitHub
+, cmake
+, pkgs
+, tree
+, cudaArch ? 61
+}:
+
+let
+  libcudaDir = "/run/opengl-driver/lib";
+in
+stdenv.mkDerivation rec {
+  inherit (pkgs.cudaPackages) cudatoolkit cuda_cudart;
+
+  version = "6.17.0";
+  pname = "xmrig-cuda";
+  src = fetchFromGitHub {
+    owner = "xmrig";
+    repo = "xmrig-cuda";
+    rev = "v${version}";
+    sha256 = "sha256-vRVLmMgCG42btm0jcteZiftchjRZotBgT98znQV0I+k=";
+  };
+
+  nativeBuildInputs = [ cmake autoAddOpenGLRunpathHook ];
+
+  buildInputs = [
+    cudatoolkit
+    cuda_cudart
+  ];
+
+  cmakeFlags = [
+    "-DCUDA_TOOLKIT_ROOT_DIR=${cudatoolkit}"
+    "-DLIBCUDA_LIBRARY_DIR=${libcudaDir}"
+    "-DCUDA_LIB=${libcudaDir}/libcuda.so"
+    "-DCUDA_CUDA_LIBRARY=${libcudaDir}/libcuda.so"
+    "-DCUDA_CUDART_LIBRARY=${cuda_cudart}/lib/libcudart.so"
+    "-DLIBNVRTC_LIBRARY_DIR=${cudatoolkit}/lib"
+    "-DCUDA_NVRTC_LIB=${cudatoolkit}/lib/libnvrtc.so" # or from cuda_nvrtc?
+    "-DCUDA_ARCH=${builtins.toString cudaArch}"
+  ];
+
+  installPhase = ''
+    install -Dm644 libxmrig-cuda.so $out/lib/libxmrig-cuda.so
+  '';
+}

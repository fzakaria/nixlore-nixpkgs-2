From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpu-burn: unstable-2021-04-29 -> unstable-2023-04-13
Date: Wed, 16 Aug 2023 15:00:45 +0000
Message-ID: <249554.patch.6a9e12d552a5@nixpkgs.nixlore.dev>
In-Reply-To: <249554@nixpkgs.nixlore.dev>
References: <249554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249554/commits/6a9e12d552a58960e71e99780313bbcc324d5edd
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gpu-burn/default.nix | 49 ++++++++++++++-------
 pkgs/top-level/all-packages.nix             |  4 +-
 2 files changed, 34 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/gpu-burn/default.nix b/pkgs/applications/misc/gpu-burn/default.nix
index ad11b734762e..c16406074819 100644
--- a/pkgs/applications/misc/gpu-burn/default.nix
+++ b/pkgs/applications/misc/gpu-burn/default.nix
@@ -1,45 +1,62 @@
-{ lib, stdenv, fetchFromGitHub, addOpenGLRunpath, cudatoolkit }:
-
-stdenv.mkDerivation rec {
+{ lib
+, fetchFromGitHub
+, cudaPackages
+}:
+let
+  inherit (cudaPackages) cuda_nvcc cuda_cudart libcublas;
+in
+
+cudaPackages.backendStdenv.mkDerivation rec {
   pname = "gpu-burn";
-  version = "unstable-2021-04-29";
+  version = "unstable-2023-04-13";
 
   src = fetchFromGitHub {
     owner = "wilicc";
     repo = "gpu-burn";
-    rev = "1e9a84f4bec3b0835c00daace45d79ed6c488edb";
-    sha256 = "sha256-x+kta81Z08PsBgbf+fzRTXhNXUPBd5w8bST/T5nNiQA=";
+    rev = "564a9a6d4e953d668bf7584a9c575679d861b1a7";
+    hash = "sha256-hZ6XOgB4h840BhX1HYUiNwcv+8lI04SypMqkLjPNcH4=";
   };
 
   postPatch = ''
     substituteInPlace gpu_burn-drv.cpp \
-      --replace "const char *kernelFile = \"compare.ptx\";" \
-                "const char *kernelFile = \"$out/share/compare.ptx\";"
+      --replace '"compare.ptx"' "\"$out/share/compare.ptx\""
   '';
 
-  buildInputs = [ cudatoolkit ];
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cudaPackages.autoAddOpenGLRunpathHook
+  ];
 
-  nativeBuildInputs = [ addOpenGLRunpath ];
+  buildInputs = [
+    cuda_cudart
+    cuda_nvcc
+    libcublas
+  ];
 
-  makeFlags = [ "CUDAPATH=${cudatoolkit}" ];
+  makeFlags = [
+    "CUDAPATH=/does-not-exist"
+    "NVCC=${cuda_nvcc}/bin/nvcc"
+  ];
 
-  LDFLAGS = "-L${cudatoolkit}/lib/stubs";
+  LDFLAGS = [ "-L${cuda_cudart}/lib/stubs" ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/{bin,share}
     cp gpu_burn $out/bin/
     cp compare.ptx $out/share/
-  '';
 
-  postFixup = ''
-    addOpenGLRunpath $out/bin/gpu_burn
+    runHook postInstall
   '';
 
   meta = with lib; {
     homepage = "http://wili.cc/blog/gpu-burn.html";
     description = "Multi-GPU CUDA stress test";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ elohmeier ];
+    mainProgram = "gpu_burn";
+    maintainers = [ maintainers.elohmeier ] ++ teams.deshaw.members;
     license = licenses.bsd2;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9240c4306ca..20510163ef2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5484,9 +5484,7 @@ with pkgs;
   };
 
   gpu-burn = callPackage ../applications/misc/gpu-burn {
-    # gpu-burn doesn't build on gcc11. CUDA 11.3 is the last version to use
-    # pre-gcc11, in particular gcc9.
-    stdenv = gcc9Stdenv;
+    cudaPackages = cudaPackages_11_8; # requires cuda 11.8
   };
 
   gpu-viewer = callPackage ../applications/misc/gpu-viewer { };

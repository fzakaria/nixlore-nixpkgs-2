From: "Daniel Barter" <danielbarter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oneDNN: enable opencl support
Date: Wed, 12 Jul 2023 00:47:03 +0000
Message-ID: <242959.patch.2b62a11aa85f@nixpkgs.nixlore.dev>
In-Reply-To: <242959@nixpkgs.nixlore.dev>
References: <242959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242959/commits/2b62a11aa85fa28ab849a00a130df110b90d0171
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oneDNN/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/oneDNN/default.nix b/pkgs/development/libraries/oneDNN/default.nix
index 7eb656978e5f..8984a25a448f 100644
--- a/pkgs/development/libraries/oneDNN/default.nix
+++ b/pkgs/development/libraries/oneDNN/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, cmake }:
+{ stdenv, lib, fetchFromGitHub, cmake, with_opencl ? false,  ocl-icd, opencl-headers }:
 
 # This was originally called mkl-dnn, then it was renamed to dnnl, and it has
 # just recently been renamed again to oneDNN. See here for details:
@@ -21,6 +21,13 @@ stdenv.mkDerivation rec {
   # Tests fail on some Hydra builders, because they do not support SSE4.2.
   doCheck = false;
 
+  OPENCLROOT = if with_opencl then ocl-icd else "";
+  cmakeFlags = if with_opencl then [
+    "-DDNNL_GPU_RUNTIME=OCL"
+    "-DCMAKE_PREFIX_PATH=${opencl-headers}"
+    "-DONEDNN_BUILD_GRAPH=OFF"
+  ] else [];
+
   # Fixup bad cmake paths
   postInstall = ''
     substituteInPlace $out/lib/cmake/dnnl/dnnl-config.cmake \

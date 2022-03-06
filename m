From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mxnet: allow to compile without sse/f16c
Date: Sun, 06 Mar 2022 08:39:54 +0000
Message-ID: <162981.patch.7c553159b3e3@nixpkgs.nixlore.dev>
In-Reply-To: <162981@nixpkgs.nixlore.dev>
References: <162981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162981/commits/7c553159b3e390341f31b7c8659478c2fd4e5a82
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix "illegal instruction" errors
---
 pkgs/applications/science/math/mxnet/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
index c9ffb8ed5cb3..83a545cf54dd 100644
--- a/pkgs/applications/science/math/mxnet/default.nix
+++ b/pkgs/applications/science/math/mxnet/default.nix
@@ -2,6 +2,11 @@
 , opencv3, gtest, blas, gomp, llvmPackages, perl
 , cudaSupport ? config.cudaSupport or false, cudatoolkit, nvidia_x11
 , cudnnSupport ? cudaSupport, cudnn
+, sseSupport   ? true
+, f16cSupport  ? true
+#, sseSupport   ? stdenv.hostPlatform.sseSupport
+#, f16cSupport  ? stdenv.hostPlatform.f16cSupport
+# TODO implement in nixpkgs/lib/systems/architectures.nix
 }:
 
 assert cudnnSupport -> cudaSupport;
@@ -38,8 +43,12 @@ stdenv.mkDerivation rec {
     ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
     ++ lib.optional cudnnSupport cudnn;
 
+  # https://github.com/apache/incubator-mxnet/blob/v1.x/config/
   cmakeFlags =
-    [ "-DUSE_MKL_IF_AVAILABLE=OFF" ]
+    [ "-DUSE_MKL_IF_AVAILABLE=OFF"
+      "-DUSE_SSE=${if sseSupport then "ON" else "OFF"}"
+      "-DUSE_F16C=${if f16cSupport then "ON" else "OFF"}"
+    ]
     ++ (if cudaSupport then [
       "-DUSE_OLDCMAKECUDA=ON"  # see https://github.com/apache/incubator-mxnet/issues/10743
       "-DCUDA_ARCH_NAME=All"

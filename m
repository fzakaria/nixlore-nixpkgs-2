From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_rocm.llvm: mark as broken on aarch64-linux
Date: Thu, 30 Mar 2023 11:17:08 +0000
Message-ID: <223900.patch.a94d9447ef73@nixpkgs.nixlore.dev>
In-Reply-To: <223900@nixpkgs.nixlore.dev>
References: <223900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223900/commits/a94d9447ef7396751e0cd798d20743d02a820909
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/rocm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
index 75314a4b4633..7c82cc4330b9 100644
--- a/pkgs/development/compilers/llvm/rocm/default.nix
+++ b/pkgs/development/compilers/llvm/rocm/default.nix
@@ -28,7 +28,9 @@
 let
   # Stage 1
   # Base
-  llvm = callPackage ./llvm.nix { };
+  llvm = callPackage ./llvm.nix {
+    isBroken = stdenv.isAarch64; # https://github.com/RadeonOpenCompute/ROCm/issues/1831#issuecomment-1278205344
+  };
 
   # Projects
   clang-unwrapped = callPackage ./llvm.nix rec {

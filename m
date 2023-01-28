From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/30] llvmPackages_15.clang: drop the C++ std version `-DCMAKE_CXX_FLAG`
Date: Sat, 28 Jan 2023 06:56:11 +0000
Message-ID: <213092.patch.13d396e7f3da@nixpkgs.nixlore.dev>
In-Reply-To: <213092@nixpkgs.nixlore.dev>
References: <213092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213092/commits/13d396e7f3da681a1538b010abb7f9fa1445662e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1085220705
(cherry picked from commit 404ef6b6c92f342047b0cac79ae211189c8d09ff)
---
 pkgs/development/compilers/llvm/15/clang/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
index 6102947b1afd..faf3452c6a4e 100644
--- a/pkgs/development/compilers/llvm/15/clang/default.nix
+++ b/pkgs/development/compilers/llvm/15/clang/default.nix
@@ -28,7 +28,6 @@ let
 
     cmakeFlags = [
       "-DCLANG_INSTALL_PACKAGE_DIR=${placeholder "dev"}/lib/cmake/clang"
-      "-DCMAKE_CXX_FLAGS=-std=c++14"
       "-DCLANGD_BUILD_XPC=OFF"
       "-DLLVM_ENABLE_RTTI=ON"
     ] ++ lib.optionals enableManpages [

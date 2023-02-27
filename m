From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: expand the `NIX_BUILD_CORES` arg passed to lit at configure time
Date: Mon, 27 Feb 2023 14:26:14 +0000
Message-ID: <218620.patch.022380b0ee00@nixpkgs.nixlore.dev>
In-Reply-To: <218620@nixpkgs.nixlore.dev>
References: <218620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218620/commits/022380b0ee0025f16b7012f9b9c3bfdf1471d421
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Port of 4d3857d6ed9 ("llvmPackages_15: expand the `NIX_BUILD_CORES`
arg passed to lit at configure time").
---
 pkgs/development/compilers/llvm/git/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
index 9a0d375df9c3..db9a21a56dac 100644
--- a/pkgs/development/compilers/llvm/git/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/git/llvm/default.nix
@@ -103,7 +103,7 @@ in stdenv.mkDerivation (rec {
   preConfigure = ''
     # Workaround for configure flags that need to have spaces
     cmakeFlagsArray+=(
-      -DLLVM_LIT_ARGS='-svj''${NIX_BUILD_CORES} --no-progress-bar'
+      -DLLVM_LIT_ARGS="-svj''${NIX_BUILD_CORES} --no-progress-bar"
     )
   '';
 

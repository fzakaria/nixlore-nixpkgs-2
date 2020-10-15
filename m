From: "John Ericson" <git@JohnEricson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvm-10: Fix definition of nativeCC
Date: Thu, 15 Oct 2020 09:53:54 +0000
Message-ID: <100574.patch.a9f3aa88d7f7@nixpkgs.nixlore.dev>
In-Reply-To: <100574@nixpkgs.nixlore.dev>
References: <100574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100574/commits/a9f3aa88d7f7c26b5462dec4db320f61c2f6f97d
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv` takes tools from the previous stage, so:

1. `pkgsBuildBuild`: `(?1, x, x)`
2. `pkgsBuildBuild.stdenv.cc`: `(?0, ?1, x)`

while:

1. `pkgsBuildBuild`: `(?1, x, x)`
2. `pkgsBuildBuild.targetPackages`: `(x, x, ?2)`
3. `pkgsBuildBuild.targetPackages.stdenv.cc`: `(?1, x, x)`
---
 pkgs/development/compilers/llvm/10/llvm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/10/llvm.nix b/pkgs/development/compilers/llvm/10/llvm.nix
index 0967d9c74cb1..833f78f0ac2e 100644
--- a/pkgs/development/compilers/llvm/10/llvm.nix
+++ b/pkgs/development/compilers/llvm/10/llvm.nix
@@ -124,7 +124,7 @@ in stdenv.mkDerivation (rec {
     "-DLLVM_TABLEGEN=${buildPackages.llvm_10}/bin/llvm-tblgen"
     (
       let
-        nativeCC = pkgsBuildBuild.stdenv.cc;
+        nativeCC = pkgsBuildBuild.targetPackages.stdenv.cc;
         nativeBintools = nativeCC.bintools.bintools;
         nativeToolchainFlags = [
           "-DCMAKE_C_COMPILER=${nativeCC}/bin/${nativeCC.targetPrefix}cc"

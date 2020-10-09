From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] simplify, now that the directories are known
Date: Fri, 09 Oct 2020 12:59:54 +0000
Message-ID: <100082.patch.601970b03639@nixpkgs.nixlore.dev>
In-Reply-To: <100082@nixpkgs.nixlore.dev>
References: <100082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100082/commits/601970b036399f1e326a18997cb3261a2abdbd16
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/11/libc++/default.nix | 3 +--
 pkgs/development/compilers/llvm/11/libc++abi.nix      | 7 +++----
 2 files changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/llvm/11/libc++/default.nix b/pkgs/development/compilers/llvm/11/libc++/default.nix
index 8784817acc68..f3b31e04ae70 100644
--- a/pkgs/development/compilers/llvm/11/libc++/default.nix
+++ b/pkgs/development/compilers/llvm/11/libc++/default.nix
@@ -12,8 +12,7 @@ stdenv.mkDerivation {
     mv libcxxabi-* libcxxabi
     unpackFile ${llvm.src}
     mv llvm-* llvm
-ls -ld *
-    export LIBCXXABI_INCLUDE_DIR="$PWD/$(ls -d libcxxabi)/include"
+    export LIBCXXABI_INCLUDE_DIR="$PWD/libcxxabi/include"
   '';
 
   patches = stdenv.lib.optional stdenv.hostPlatform.isMusl ../../libcxx-0001-musl-hacks.patch;
diff --git a/pkgs/development/compilers/llvm/11/libc++abi.nix b/pkgs/development/compilers/llvm/11/libc++abi.nix
index d3c0eaa25a3c..9fd1ec913858 100644
--- a/pkgs/development/compilers/llvm/11/libc++abi.nix
+++ b/pkgs/development/compilers/llvm/11/libc++abi.nix
@@ -27,14 +27,13 @@ stdenv.mkDerivation {
     mv libcxx-* libcxx
     unpackFile ${llvm.src}
     mv llvm-* llvm
-ls -ld *
-    cmakeFlags+=" -DLLVM_PATH=$PWD/$(ls -d llvm) -DLIBCXXABI_LIBCXX_PATH=$PWD/$(ls -d libcxx)"
+    cmakeFlags+=" -DLLVM_PATH=$PWD/llvm -DLIBCXXABI_LIBCXX_PATH=$PWD/libcxx"
   '' + stdenv.lib.optionalString stdenv.isDarwin ''
     export TRIPLE=x86_64-apple-darwin
   '' + stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''
-    patch -p1 -d $(ls -d libcxx) -i ${../libcxx-0001-musl-hacks.patch}
+    patch -p1 -d libcxx -i ${../libcxx-0001-musl-hacks.patch}
   '' + stdenv.lib.optionalString stdenv.hostPlatform.isWasm ''
-    patch -p1 -d $(ls -d llvm) -i ${./libcxxabi-wasm.patch}
+    patch -p1 -d llvm -i ${./libcxxabi-wasm.patch}
   '';
 
   installPhase = if stdenv.isDarwin

From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] circt: Add shared libs
Date: Sun, 08 Oct 2023 07:45:49 +0000
Message-ID: <259725.patch.209248f90989@nixpkgs.nixlore.dev>
In-Reply-To: <259725@nixpkgs.nixlore.dev>
References: <259725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259725/commits/209248f9098956ac7de13a5a939fef27ce3c155b
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes adds circt's shared libs.
---
 pkgs/development/compilers/circt/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
index f8eaae9a0401..bdb1622d6573 100644
--- a/pkgs/development/compilers/circt/default.nix
+++ b/pkgs/development/compilers/circt/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
 
   cmakeDir = "../llvm/llvm";
   cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
     "-DLLVM_ENABLE_BINDINGS=OFF"
     "-DLLVM_ENABLE_OCAMLDOC=OFF"
     "-DLLVM_BUILD_EXAMPLES=OFF"
@@ -60,13 +61,17 @@ stdenv.mkDerivation rec {
     substituteInPlace cmake/modules/GenVersionFile.cmake --replace "unknown git version" "${src.rev}"
   '';
 
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    mv bin/{{fir,hls}tool,circt-{as,dis,lsp-server,opt,reduce,translate}} $out/bin
-    runHook postInstall
+  # Only keep circt-related binaries in $bin/bin
+  # Also note that bin/llvm-config may contain $dev string in its content, causing cycle references between $bin and $dev
+  postInstall = ''
+    mkdir -p $dev/bin bin-backup
+    mv $bin/bin/{fir,hls}tool $bin/bin/circt-* bin-backup
+    mv $bin/bin/* $dev/bin
+    mv bin-backup/* $bin/bin
   '';
 
+  outputs = [ "bin" "lib" "dev" "out" ];
+
   doCheck = true;
   checkTarget = "check-circt check-circt-integration";
 

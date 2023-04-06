From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] llvmPackages_16.libcxxabi: apply wasm.patch unconditionally
Date: Thu, 06 Apr 2023 14:19:17 +0000
Message-ID: <225000.patch.eb2764d64d40@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000/commits/eb2764d64d404c6bfd32c354dcd73496cb70cfc4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will catch issue like the one that was present: Since we did not
make ../llvm writeable, the patch wouldn't apply.
---
 pkgs/development/compilers/llvm/16/libcxxabi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
index cb5fa44f0700..b90698c6b9a5 100644
--- a/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxxabi/default.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation rec {
 
   postUnpack = lib.optionalString stdenv.isDarwin ''
     export TRIPLE=x86_64-apple-darwin
-  '' + lib.optionalString stdenv.hostPlatform.isWasm ''
-    patch -p1 -d llvm -i ${./wasm.patch}
   '';
 
   prePatch = ''
-    cd ../${pname}
+    cd ../
     chmod -R u+w .
+    cd ${pname}
+    patch -p1 -d ../llvm -i ${./wasm.patch}
   '';
 
   patches = [

From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] llvmPackages_16.libcxx: apply wasm.patch from libcxxabi
Date: Thu, 06 Apr 2023 14:19:18 +0000
Message-ID: <225000.patch.5e0ab54e7147@nixpkgs.nixlore.dev>
In-Reply-To: <225000@nixpkgs.nixlore.dev>
References: <225000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225000/commits/5e0ab54e714715e9dd803bf048677536b2421ea1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like sometime between LLVM 12 and 16 the platform check sneaked
into libcxx as well.
---
 pkgs/development/compilers/llvm/16/libcxx/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 94374c8a312d..420e7d91f288 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -41,8 +41,10 @@ stdenv.mkDerivation rec {
   outputs = [ "out" ] ++ lib.optional (!headersOnly) "dev";
 
   prePatch = ''
-    cd ../${basename}
+    cd ../
     chmod -R u+w .
+    cd ${basename}
+    patch -d ../llvm -p1 -i "${../libcxxabi/wasm.patch}"
   '';
 
   patches = [

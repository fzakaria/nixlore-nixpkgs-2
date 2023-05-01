From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.loongarch64-linux.freshBootstrapTools.bootstrapFiles: fix build
Date: Mon, 01 May 2023 13:22:55 +0000
Message-ID: <229289.patch.c78d0d9d3901@nixpkgs.nixlore.dev>
In-Reply-To: <229289@nixpkgs.nixlore.dev>
References: <229289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229289/commits/c78d0d9d3901a07cc9e54bcedf6f4677c9d4a2fa
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index d6815093d457..22a2b56bdc5d 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -44,7 +44,10 @@ in with pkgs; rec {
   };
 
   build =
-
+    let
+      # ${libc.src}/sysdeps/unix/sysv/linux/loongarch/lp64/libnsl.abilist does not exist!
+      withLibnsl = !stdenv.hostPlatform.isLoongArch64;
+    in
     stdenv.mkDerivation {
       name = "stdenv-bootstrap-tools";
 
@@ -69,7 +72,9 @@ in with pkgs; rec {
         cp -d ${libc.out}/lib/libdl*.so* $out/lib
         cp -d ${libc.out}/lib/librt*.so*  $out/lib
         cp -d ${libc.out}/lib/libpthread*.so* $out/lib
+      '' + lib.optionalString withLibnsl ''
         cp -d ${libc.out}/lib/libnsl*.so* $out/lib
+      '' + ''
         cp -d ${libc.out}/lib/libutil*.so* $out/lib
         cp -d ${libc.out}/lib/libnss*.so* $out/lib
         cp -d ${libc.out}/lib/libresolv*.so* $out/lib

From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_13.libcxx: require gcc >=10 on gcc platforms
Date: Fri, 03 Dec 2021 16:11:02 +0000
Message-ID: <148460.patch.7f09672a2029@nixpkgs.nixlore.dev>
In-Reply-To: <148460@nixpkgs.nixlore.dev>
References: <148460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148460/commits/7f09672a202975bcfce323fe1d0af4e745d370a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

specifically aarch64. as of version 13 libcxx does not build on gcc9.

(cherry picked from commit 54a487505a9c14fa4271ac6858a2af8c23eecbd0)
---
 pkgs/development/compilers/llvm/13/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/13/default.nix b/pkgs/development/compilers/llvm/13/default.nix
index 13be73967143..6c87366ea315 100644
--- a/pkgs/development/compilers/llvm/13/default.nix
+++ b/pkgs/development/compilers/llvm/13/default.nix
@@ -244,7 +244,12 @@ let
       inherit llvm_meta;
       stdenv = if stdenv.hostPlatform.useLLVM or false
                then overrideCC stdenv buildLlvmTools.clangNoLibcxx
-               else stdenv;
+               else (
+                 # libcxx >= 13 does not build on gcc9
+                 if stdenv.cc.isGNU && lib.versionOlder stdenv.cc.version "10"
+                 then pkgs.gcc10Stdenv
+                 else stdenv
+               );
     };
 
     libcxxabi = callPackage ./libcxxabi {

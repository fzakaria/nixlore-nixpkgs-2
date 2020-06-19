From: "Moritz Angermann" <moritz.angermann@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix GCC cross compilation
Date: Fri, 19 Jun 2020 09:02:35 +0000
Message-ID: <91089.patch.8a80c00a9869@nixpkgs.nixlore.dev>
In-Reply-To: <91089@nixpkgs.nixlore.dev>
References: <91089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91089/commits/8a80c00a9869131c864065272ebfcd6a05bb65a3
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross compiling ghc, we end up with the sanitizer libraries in ,
however they still refer to  (in their rpaths in the so's).  Thus we
have a cycle  ->  -> , and nix will complain.  I'm not sure
why they multi-output logic doesn't patchelf the rpaths, but it apparently
doesnt.
---
 pkgs/development/compilers/gcc/9/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
index 978ad75a3d26..402370889df3 100644
--- a/pkgs/development/compilers/gcc/9/default.nix
+++ b/pkgs/development/compilers/gcc/9/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation ({
 
   inherit patches;
 
-  outputs = [ "out" "man" "info" ] ++ stdenv.lib.optional (!langJit) "lib";
+  outputs = [ "out" "man" "info" ] ++ stdenv.lib.optional (!langJit && targetPlatform == hostPlatform) "lib";
   setOutputFlags = false;
   NIX_NO_SELF_RPATH = true;
 

From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/development/compilers/llvm/11/compiler-rt.nix
Date: Thu, 30 Jul 2020 00:42:30 +0000
Message-ID: <94204.patch.603c94c04dbe@nixpkgs.nixlore.dev>
In-Reply-To: <94204@nixpkgs.nixlore.dev>
References: <94204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94204/commits/603c94c04dbed6011fccfdcace5c37afc757f760
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: conferno <conferno@camfex.cz>
---
 pkgs/development/compilers/llvm/11/compiler-rt.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/11/compiler-rt.nix b/pkgs/development/compilers/llvm/11/compiler-rt.nix
index c2bb22e28654..a5ae6fd66023 100644
--- a/pkgs/development/compilers/llvm/11/compiler-rt.nix
+++ b/pkgs/development/compilers/llvm/11/compiler-rt.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./compiler-rt-codesign.patch # Revert compiler-rt commit that makes codesign mandatory
-    ./find-darwin-sdk-version.patch # don't test for macOS being >= 10.15
   ]# ++ stdenv.lib.optional stdenv.hostPlatform.isMusl ./sanitizers-nongnu.patch
     ++ stdenv.lib.optional stdenv.hostPlatform.isAarch32 ./compiler-rt-armv7l.patch;
 

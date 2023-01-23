From: "Daniel Fullmer" <danielrf12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidjson: disable checks when cross-compiling
Date: Mon, 23 Jan 2023 02:18:41 +0000
Message-ID: <212200.patch.ce34a2478a5e@nixpkgs.nixlore.dev>
In-Reply-To: <212200@nixpkgs.nixlore.dev>
References: <212200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212200/commits/ce34a2478a5edc6fec140b2d68049b360f1adfe5
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package fails to build if checks are enabled when cross-compiling.
Tested by building pkgsCross.aarch64-multiplatform.rapidjson

 > [100%] Linking CXX executable ../../bin/unittest
 > /nix/store/ipak3y23yapryhbp3nqcywl25g0wj9h5-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld: cannot find -lgtest: No such file or directory
 > /nix/store/ipak3y23yapryhbp3nqcywl25g0wj9h5-aarch64-unknown-linux-gnu-binutils-2.39/bin/aarch64-unknown-linux-gnu-ld: cannot find -lgtest_main: No such file or directory
 > collect2: error: ld returned 1 exit status
---
 pkgs/development/libraries/rapidjson/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
index 989a88f111e3..611b39b85236 100644
--- a/pkgs/development/libraries/rapidjson/default.nix
+++ b/pkgs/development/libraries/rapidjson/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  doCheck = !stdenv.hostPlatform.isStatic;
+  doCheck = !stdenv.hostPlatform.isStatic && (stdenv.buildPlatform == stdenv.hostPlatform);
 
   meta = with lib; {
     description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";

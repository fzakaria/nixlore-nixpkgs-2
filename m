From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "aws-c-common: fix build with cmake 3.19"
Date: Tue, 08 Dec 2020 16:47:21 +0000
Message-ID: <106363.patch.336c0f1dc4f1@nixpkgs.nixlore.dev>
In-Reply-To: <106363@nixpkgs.nixlore.dev>
References: <106363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106363/commits/336c0f1dc4f1820d6584ff4f7e34ca75cabc5185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 42c89295db3ea0e5629a745c01c856bb728864fd.

no longer needed with cmake namelink fixes
---
 pkgs/development/libraries/aws-c-common/default.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/aws-c-common/default.nix b/pkgs/development/libraries/aws-c-common/default.nix
index 6470566d5c71..b028813558f5 100644
--- a/pkgs/development/libraries/aws-c-common/default.nix
+++ b/pkgs/development/libraries/aws-c-common/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fetchpatch }:
+{ lib, stdenv, fetchFromGitHub, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "aws-c-common";
@@ -13,15 +13,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  # can be removed once https://github.com/awslabs/aws-c-common/pull/735 gets merged, and version bumped
-  patches = [
-    (fetchpatch {
-      name = "fix-re-export-of-target.patch";
-      url = "https://github.com/awslabs/aws-c-common/pull/735/commits/3fca5c629ce0c4d66f50f7152685f3fe73941cb4.patch";
-      sha256 = "056f9kyg1c4lwjq8n0r28w1n3zbwrwpi1wbqabk99gaayg46x35a";
-    })
-  ];
-
   NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin
     "-Wno-nullability-extension -Wno-typedef-redefinition";
 

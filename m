From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "aws-checksums: fix build with cmake 3.19"
Date: Tue, 08 Dec 2020 16:47:20 +0000
Message-ID: <106363.patch.b173bc84eb9b@nixpkgs.nixlore.dev>
In-Reply-To: <106363@nixpkgs.nixlore.dev>
References: <106363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106363/commits/b173bc84eb9b3a4a7aa0f8ce87b193dcf41eaa6b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 61574a09d60db02b0f8546c25eec1aaeb9a2cb47.

no longer needed after namelink fixes to cmake
---
 pkgs/development/libraries/aws-checksums/default.nix | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/aws-checksums/default.nix b/pkgs/development/libraries/aws-checksums/default.nix
index ea3633d2e4d9..d4ba15e52db4 100644
--- a/pkgs/development/libraries/aws-checksums/default.nix
+++ b/pkgs/development/libraries/aws-checksums/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fetchpatch }:
+{ lib, stdenv, fetchFromGitHub, cmake }:
 
 stdenv.mkDerivation rec {
   pname = "aws-checksums";
@@ -13,14 +13,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
-  # can be removed once https://github.com/awslabs/aws-checksums/pull/40 gets merged, and version bumped
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/awslabs/aws-checksums/pull/40/commits/fb5a57b3c072bd88e45de76fbb76bdc89c67b193.patch";
-      sha256 = "056f9kyg1c4lwjq8n0r28w1n3zbwrwpi1wbqabk99gaayg46x35a";
-    })
-  ];
-
   cmakeFlags = [ "-DBUILD_SHARED_LIBS:BOOL=ON" ];
 
   meta = with lib; {

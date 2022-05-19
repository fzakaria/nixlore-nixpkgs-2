From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deepdiff: fixup after incorrect update
Date: Thu, 19 May 2022 06:23:11 +0000
Message-ID: <173575.patch.b796a456351b@nixpkgs.nixlore.dev>
In-Reply-To: <173575@nixpkgs.nixlore.dev>
References: <173575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173575/commits/b796a456351bfedc7545c48ecbbd68e0dc5fc99c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 53466092b (PR #173429) forgot to update the source hash,
and that's why it had to skip the test fixed upstream.
---
 pkgs/development/python-modules/deepdiff/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index cba0ac56396e..c0519332342e 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "seperman";
     repo = "deepdiff";
     rev = "v${version}";
-    hash = "sha256-0UBx7sH2iMrLVl5FtHNTwoecLHi8GbInn75G3FSg4gk=";
+    hash = "sha256-7eagu6lef5bc/4KU3y067LFOGtH6whda1ocBuRHS/kI=";
   };
 
   postPatch = ''
@@ -49,11 +49,6 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  disabledTests = [
-    # Assertion issue with the decimal places
-    "test_get_numeric_types_distance"
-  ];
-
   meta = with lib; {
     description = "Deep Difference and Search of any Python object/data";
     homepage = "https://github.com/seperman/deepdiff";

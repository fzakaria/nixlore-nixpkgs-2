From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python3Packages.pyjwt: disable failing test for 1.7.1"
Date: Mon, 10 May 2021 15:10:22 +0000
Message-ID: <122461.patch.d515fcf049c0@nixpkgs.nixlore.dev>
In-Reply-To: <122461@nixpkgs.nixlore.dev>
References: <122461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122461/commits/d515fcf049c00b51bb181a7058b4cb63636469a5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b56bd9afccf63152eb59f891863458049aa4a8e3.
---
 pkgs/development/python-modules/pyjwt/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 104dadbd3966..4617869988f6 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -29,11 +29,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = lib.optionals (lib.versionOlder version "2.0") [
-    # ecdsa changed internal behavior, required if one does 1.7.1 overriding
-    "ec_verify_should_return_false_if_signature_invalid"
-  ];
-
   pythonImportsCheck = [ "jwt" ];
 
   meta = with lib; {

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python311Packages.logbook: switch to pytestCheckHook
Date: Fri, 25 Aug 2023 12:08:12 +0000
Message-ID: <251354.patch.45b5ebde0974@nixpkgs.nixlore.dev>
In-Reply-To: <251354@nixpkgs.nixlore.dev>
References: <251354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251354/commits/45b5ebde0974d13ce51cba0d1bd9977c4788ed42
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/logbook/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/logbook/default.nix b/pkgs/development/python-modules/logbook/default.nix
index 5fc43a8801f0a..f21bf3e1ce257 100644
--- a/pkgs/development/python-modules/logbook/default.nix
+++ b/pkgs/development/python-modules/logbook/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , isPy3k
-, pytest
+, pytestCheckHook
 , mock
 , brotli
 }:
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    pytest
+    pytestCheckHook
   ] ++ lib.optionals (!isPy3k) [
     mock
   ];
@@ -27,11 +27,6 @@ buildPythonPackage rec {
     brotli
   ];
 
-  checkPhase = ''
-    find tests -name \*.pyc -delete
-    py.test tests
-  '';
-
   # Some of the tests use localhost networking.
   __darwinAllowLocalNetworking = true;
 

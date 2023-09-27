From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.walrus: disable on unsupported Python releases
Date: Wed, 27 Sep 2023 14:45:43 +0000
Message-ID: <257655.patch.c890002d6853@nixpkgs.nixlore.dev>
In-Reply-To: <257655@nixpkgs.nixlore.dev>
References: <257655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257655/commits/c890002d685325f96274dc753ffb59154911805f
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/walrus/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
index 2394f0fc443c..73376590bda3 100644
--- a/pkgs/development/python-modules/walrus/default.nix
+++ b/pkgs/development/python-modules/walrus/default.nix
@@ -2,6 +2,7 @@
 , pkgs
 , buildPythonPackage
 , fetchFromGitHub
+, pythonOlder
 , redis
 , unittestCheckHook
 }:
@@ -11,10 +12,12 @@ buildPythonPackage rec {
   version = "0.9.3";
   format = "setuptools";
 
+  disabled = pythonOlder "3.7";
+
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = "walrus";
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-jinYMGSBAY8HTg92qU/iU5vGIrrDr5SeQG0XjsBVfcc=";
   };
 
@@ -22,7 +25,9 @@ buildPythonPackage rec {
     redis
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
 
   preCheck = ''
     ${pkgs.redis}/bin/redis-server &
@@ -33,12 +38,14 @@ buildPythonPackage rec {
     kill $REDIS_PID
   '';
 
-  pythonImportsCheck = [ "walrus" ];
+  pythonImportsCheck = [
+    "walrus"
+  ];
 
   meta = with lib; {
     description = "Lightweight Python utilities for working with Redis";
     homepage = "https://github.com/coleifer/walrus";
-    changelog = "https://github.com/coleifer/walrus/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/coleifer/walrus/blob/${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ mbalatsko ];
   };

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.pyflume: update disabled
Date: Thu, 17 Aug 2023 22:04:57 +0000
Message-ID: <249832.patch.bc86c9e2d5dc@nixpkgs.nixlore.dev>
In-Reply-To: <249832@nixpkgs.nixlore.dev>
References: <249832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249832/commits/bc86c9e2d5dcb96e6569467409d54e0f4d30017b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add format
- adjust inputs
---
 pkgs/development/python-modules/pyflume/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyflume/default.nix b/pkgs/development/python-modules/pyflume/default.nix
index d8bca567857b..fc0ef714ce99 100644
--- a/pkgs/development/python-modules/pyflume/default.nix
+++ b/pkgs/development/python-modules/pyflume/default.nix
@@ -5,7 +5,6 @@
 , pythonOlder
 , pyjwt
 , ratelimit
-, pytz
 , requests
 , requests-mock
 }:
@@ -13,7 +12,9 @@
 buildPythonPackage rec {
   pname = "pyflume";
   version = "0.7.2";
-  disabled = pythonOlder "3.7";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "ChrisMandich";
@@ -25,7 +26,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     pyjwt
     ratelimit
-    pytz
     requests
   ];
 
@@ -34,7 +34,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "pyflume" ];
+  pythonImportsCheck = [
+    "pyflume"
+  ];
 
   meta = with lib; {
     description = "Python module to work with Flume sensors";

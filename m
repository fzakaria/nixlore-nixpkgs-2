From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.agate: update disabled
Date: Sun, 30 Apr 2023 18:39:52 +0000
Message-ID: <229158.patch.b1f267d40b86@nixpkgs.nixlore.dev>
In-Reply-To: <229158@nixpkgs.nixlore.dev>
References: <229158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229158/commits/b1f267d40b86fd209e4cffaa2dc6743c740c324a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- remove postPatch section
---
 pkgs/development/python-modules/agate/default.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index 21691b5c408d..80daa780685b 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -14,7 +14,6 @@
 , pytimeparse
 , pythonOlder
 , pytz
-, six
 }:
 
 buildPythonPackage rec {
@@ -22,12 +21,12 @@ buildPythonPackage rec {
   version = "1.7.1";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "wireservice";
     repo = pname;
-    rev = version;
+    rev = "refs/tags/${version}";
     hash = "sha256-7Ew9bgeheymCL8xXSW5li0LdFvGYb/7gPxmC4w6tHvM=";
   };
 
@@ -38,7 +37,6 @@ buildPythonPackage rec {
     parsedatetime
     python-slugify
     pytimeparse
-    six
   ];
 
   nativeCheckInputs = [
@@ -50,12 +48,6 @@ buildPythonPackage rec {
     pytz
   ];
 
-  postPatch = ''
-    # No Python 2 support, thus constraint is not needed
-    substituteInPlace setup.py \
-      --replace "'parsedatetime>=2.1,!=2.5,!=2.6'," "'parsedatetime>=2.1',"
-  '';
-
   checkPhase = ''
     LC_ALL="en_US.UTF-8" nosetests tests
   '';
@@ -67,6 +59,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python data analysis library that is optimized for humans instead of machines";
     homepage = "https://github.com/wireservice/agate";
+    changelog = "https://github.com/wireservice/agate/blob/${version}/CHANGELOG.rst";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ vrthra ];
   };

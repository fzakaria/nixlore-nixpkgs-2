From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python10Packages.aiosmtpd: enable tests
Date: Sun, 01 Jan 2023 10:00:11 +0000
Message-ID: <208598.patch.01bcb1eb3131@nixpkgs.nixlore.dev>
In-Reply-To: <208598@nixpkgs.nixlore.dev>
References: <208598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208598/commits/01bcb1eb3131dd73f5fef37109fd2cdc2ebab795
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add changelog to meta
- update disabled
---
 pkgs/development/python-modules/aiosmtpd/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmtpd/default.nix b/pkgs/development/python-modules/aiosmtpd/default.nix
index bf66776e9e18..f7b79c2a11a8 100644
--- a/pkgs/development/python-modules/aiosmtpd/default.nix
+++ b/pkgs/development/python-modules/aiosmtpd/default.nix
@@ -14,13 +14,13 @@ buildPythonPackage rec {
   version = "1.4.3";
   format = "setuptools";
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = pname;
-    rev = version;
-    sha256 = "sha256-QtLtw+2jEPLOxa45vDEbWEaSZ8RIyxf1zkZjR34Wu+8=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-QtLtw+2jEPLOxa45vDEbWEaSZ8RIyxf1zkZjR34Wu+8=";
   };
 
   propagatedBuildInputs = [
@@ -35,9 +35,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Fixes for Python 3.10 can't be applied easily, https://github.com/aio-libs/aiosmtpd/pull/294
-  doCheck = pythonOlder "3.10";
-
   disabledTests = [
     # Requires git
     "test_ge_master"
@@ -52,6 +49,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Asyncio based SMTP server";
     homepage = "https://aiosmtpd.readthedocs.io/";
+    changelog = "https://github.com/aio-libs/aiosmtpd/releases/tag/${version}";
     longDescription = ''
       This is a server for SMTP and related protocols, similar in utility to the
       standard library's smtpd.py module.

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyvicare: 2.25.0 -> 2.27.1
Date: Thu, 04 May 2023 08:12:59 +0000
Message-ID: <229842.patch.6a54ce23e253@nixpkgs.nixlore.dev>
In-Reply-To: <229842@nixpkgs.nixlore.dev>
References: <229842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229842/commits/6a54ce23e2532baf587d1e1427fc8bb794d96bdc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/somm15/PyViCare/compare/refs/tags/2.25.0...2.27.1
---
 .../python-modules/pyvicare/default.nix       | 24 +++++++++----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index 14773604be36..846eacbf1bc4 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -1,16 +1,16 @@
 { lib
+, authlib
 , buildPythonPackage
 , fetchFromGitHub
 , pkce
 , pytestCheckHook
 , pythonOlder
-, requests-oauthlib
 , simplejson
 }:
 
 buildPythonPackage rec {
   pname = "pyvicare";
-  version = "2.25.0";
+  version = "2.27.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,28 +18,28 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "somm15";
     repo = "PyViCare";
-    rev = version;
-    hash = "sha256-OZvYl8wl8kOIOfsWVn74XFKMX/jAmtoMTIEQpAZmTeo=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-PlXVsDLCEBjsll9cXPJqvNSFyjtGol9jXYWzaYHWNw4=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "version_config=True," 'version="${version}",' \
+      --replace "'setuptools-git-versioning<1.8.0'" ""
+  '';
+
   propagatedBuildInputs = [
-    requests-oauthlib
-    simplejson
+    authlib
     pkce
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    simplejson
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "version_config=True," 'version="${version}",' \
-      --replace "'setuptools-git-versioning<1.8.0'" ""
-  '';
-
   pythonImportsCheck = [
     "PyViCare"
   ];

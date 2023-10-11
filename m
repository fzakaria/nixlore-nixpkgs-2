From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zope-contenttype: refactor
Date: Wed, 11 Oct 2023 02:20:47 +0000
Message-ID: <260333.patch.c3cf8c3f92a4@nixpkgs.nixlore.dev>
In-Reply-To: <260333@nixpkgs.nixlore.dev>
References: <260333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260333/commits/c3cf8c3f92a4e822500bdaa6caf109132450d05a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zope-contenttype/default.nix              | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zope-contenttype/default.nix b/pkgs/development/python-modules/zope-contenttype/default.nix
index ea457d47ce06..5e05ccb6c519 100644
--- a/pkgs/development/python-modules/zope-contenttype/default.nix
+++ b/pkgs/development/python-modules/zope-contenttype/default.nix
@@ -1,12 +1,15 @@
 { lib
 , buildPythonPackage
 , fetchPypi
+, setuptools
 , zope_testrunner
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "zope-contenttype";
   version = "4.6";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "zope.contenttype";
@@ -14,12 +17,24 @@ buildPythonPackage rec {
     hash = "sha256-NnVoeLxSWzY2TQ1b2ZovCw/TuaUND+m73Eqxs4rCOAA=";
   };
 
-  nativeCheckInputs = [ zope_testrunner ];
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    zope_testrunner
+  ];
+
+  pythonImportsCheck = [
+    "zope.contenttype"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/zopefoundation/zope.contenttype";
     description = "A utility module for content-type (MIME type) handling";
-    license = licenses.zpl20;
+    changelog = "https://github.com/zopefoundation/zope.contenttype/blob/${version}/CHANGES.rst";
+    license = licenses.zpl21;
     maintainers = with maintainers; [ goibhniu ];
   };
 }

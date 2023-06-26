From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.readme_renderer: 40.0 -> 42.0
Date: Mon, 26 Jun 2023 06:34:18 +0000
Message-ID: <239872.patch.91359844e3fc@nixpkgs.nixlore.dev>
In-Reply-To: <239872@nixpkgs.nixlore.dev>
References: <239872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239872/commits/91359844e3fc597e336de6b0efba15bda9c805fc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pypa/readme_renderer/blob/42.0/CHANGES.rst
---
 .../readme_renderer/default.nix               | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/readme_renderer/default.nix b/pkgs/development/python-modules/readme_renderer/default.nix
index d8e1a2dab18b..82772e5f641f 100644
--- a/pkgs/development/python-modules/readme_renderer/default.nix
+++ b/pkgs/development/python-modules/readme_renderer/default.nix
@@ -5,24 +5,30 @@
 , docutils
 , fetchPypi
 , mock
+, nh3
 , pygments
 , pytestCheckHook
 , pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "readme-renderer";
-  version = "40.0";
-  format = "setuptools";
+  version = "42.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "readme_renderer";
     inherit version;
-    hash = "sha256-n3e1GdltA9fX3ORJd7pUMJChQ5fE9g3ltutbgEgRCqQ=";
+    hash = "sha256-LVVIn4O+SZL+RFSTnRoFHDPturd46Cdh0GDJ/GswjNE=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     bleach
     cmarkgfm
@@ -32,14 +38,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     mock
+    nh3
     pytestCheckHook
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "cmarkgfm>=0.5.0,<0.7.0" "cmarkgfm>=0.5.0,<1"
-  '';
-
   disabledTests = [
     # https://github.com/pypa/readme_renderer/issues/221
     "test_GFM_"

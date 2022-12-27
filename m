From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.scikit-hep-testdata: add changelog to meta
Date: Tue, 27 Dec 2022 00:59:13 +0000
Message-ID: <207894.patch.807d41c77fdc@nixpkgs.nixlore.dev>
In-Reply-To: <207894@nixpkgs.nixlore.dev>
References: <207894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207894/commits/807d41c77fdc3068eb03f03a86b65ab9f822c63d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on older Python releases
---
 .../scikit-hep-testdata/default.nix           | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-hep-testdata/default.nix b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
index 1c6c2a1d640e..1e8b6263b8a0 100644
--- a/pkgs/development/python-modules/scikit-hep-testdata/default.nix
+++ b/pkgs/development/python-modules/scikit-hep-testdata/default.nix
@@ -6,6 +6,7 @@
 , pyyaml
 , requests
 , setuptools-scm
+, pythonOlder
 }:
 
 buildPythonPackage rec {
@@ -13,33 +14,40 @@ buildPythonPackage rec {
   version = "0.4.25";
   format = "pyproject";
 
-  # fetch from github as we want the data files
-  # https://github.com/scikit-hep/scikit-hep-testdata/issues/60
+  disabled = pythonOlder "3.6";
+
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-JiQaGyvoECylcJHWR2xm8ob5fA+0FmIEQpTuxxysvlw=";
+    hash = "sha256-JiQaGyvoECylcJHWR2xm8ob5fA+0FmIEQpTuxxysvlw=";
   };
 
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
   nativeBuildInputs = [
     setuptools-scm
   ];
+
   propagatedBuildInputs = [
     pyyaml
     requests
-  ] ++ lib.optional (!pythonAtLeast "3.9") importlib-resources;
-
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  ] ++ lib.optional (!pythonAtLeast "3.9") [
+    importlib-resources
+  ];
 
   SKHEP_DATA = 1; # install the actual root files
 
   doCheck = false; # tests require networking
-  pythonImportsCheck = [ "skhep_testdata" ];
+
+  pythonImportsCheck = [
+    "skhep_testdata"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/scikit-hep/scikit-hep-testdata";
     description = "A common package to provide example files (e.g., ROOT) for testing and developing packages against";
+    changelog = "https://github.com/scikit-hep/scikit-hep-testdata/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ veprbl ];
   };

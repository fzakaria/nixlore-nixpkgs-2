From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyipma: 3.0.0 -> 3.0.2
Date: Mon, 08 Aug 2022 22:50:36 +0000
Message-ID: <185737.patch.534b168eaad4@nixpkgs.nixlore.dev>
In-Reply-To: <185737@nixpkgs.nixlore.dev>
References: <185737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185737/commits/534b168eaad40e3684aaf0379bf453b997fcca78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyipma/default.nix         | 42 ++++++++++++++-----
 1 file changed, 32 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyipma/default.nix b/pkgs/development/python-modules/pyipma/default.nix
index 83e09317661f..6a9847d3778f 100644
--- a/pkgs/development/python-modules/pyipma/default.nix
+++ b/pkgs/development/python-modules/pyipma/default.nix
@@ -1,20 +1,28 @@
 { lib
 , aiohttp
+, aioresponses
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, freezegun
+, mock
 , geopy
+, pytest-asyncio
+, pytestCheckHook
 , pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "pyipma";
-  version = "3.0.0";
+  version = "3.0.2";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
-  # Request for GitHub releases, https://github.com/dgomes/pyipma/issues/10
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-LfnatA8CimHIXH3f3T4PatDBIEhh6vlQtI080iu8UEg=";
+  src = fetchFromGitHub {
+    owner = "dgomes";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-AF4bwEsAwJ5MoBQieNDFQ00LILJu+bZZttw4T5+6gkk=";
   };
 
   propagatedBuildInputs = [
@@ -22,13 +30,27 @@ buildPythonPackage rec {
     geopy
   ];
 
-  # Project has no tests included in the PyPI releases
-  doCheck = false;
+  checkInputs = [
+    aioresponses
+    freezegun
+    mock
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
-  pythonImportsCheck = [ "pyipma" ];
+  pythonImportsCheck = [
+    "pyipma"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_auxiliar.py"
+    "tests/test_location.py"
+    "tests/test_sea_forecast.py"
+  ];
 
   meta = with lib; {
-    description = "Python library to retrieve information from Instituto Português do Mar e Atmosfera";
+    description = "Library to retrieve information from Instituto Português do Mar e Atmosfera";
     homepage = "https://github.com/dgomes/pyipma";
     license = with licenses; [ mit ];
     maintainers = with maintainers; [ fab ];

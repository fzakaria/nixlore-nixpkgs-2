From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ibis-framework: relax atpublic constraint
Date: Mon, 14 Feb 2022 15:47:40 +0000
Message-ID: <160001.patch.1fc19f2f5271@nixpkgs.nixlore.dev>
In-Reply-To: <160001@nixpkgs.nixlore.dev>
References: <160001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160001/commits/1fc19f2f527143a80393ca68ba384226acc0db5b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix   | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 17f4553297ff..b91835954b1c 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -49,6 +49,8 @@ in
 buildPythonPackage rec {
   pname = "ibis-framework";
   version = "2.1.1";
+  format = "setuptools";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -75,7 +77,9 @@ buildPythonPackage rec {
     sqlalchemy
     tables
     toolz
-  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ] ++ lib.optionals (pythonOlder "3.8") [
+    importlib-metadata
+  ];
 
   checkInputs = [
     pytestCheckHook
@@ -85,8 +89,13 @@ buildPythonPackage rec {
     pytest-xdist
   ];
 
-  # these tests are broken upstream: https://github.com/ibis-project/ibis/issues/3291
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "atpublic>=2.3,<3" "atpublic>=2.3"
+  '';
+
   disabledTests = [
+    # These tests are broken upstream: https://github.com/ibis-project/ibis/issues/3291
     "test_summary_numeric"
     "test_summary_non_numeric"
     "test_batting_most_hits"
@@ -130,7 +139,9 @@ buildPythonPackage rec {
     export PYTEST_BACKENDS="${backendsString}"
   '';
 
-  pythonImportsCheck = [ "ibis" ] ++ (map (backend: "ibis.backends.${backend}") backends);
+  pythonImportsCheck = [
+    "ibis"
+  ] ++ (map (backend: "ibis.backends.${backend}") backends);
 
   meta = with lib; {
     description = "Productivity-centric Python Big Data Framework";

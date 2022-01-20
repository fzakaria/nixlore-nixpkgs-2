From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.ibis-framework: use pytestCheckHook
Date: Thu, 20 Jan 2022 11:06:26 +0000
Message-ID: <155850.patch.7965b464ed1b@nixpkgs.nixlore.dev>
In-Reply-To: <155850@nixpkgs.nixlore.dev>
References: <155850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155850/commits/7965b464ed1bafde3be96c771f78295c3a0ee68e
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix | 23 ++++++++-----------
 1 file changed, 9 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 707b30da1797..17f4553297ff 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pythonOlder
+, pytestCheckHook
 , atpublic
 , cached-property
 , clickhouse-driver
@@ -77,6 +78,7 @@ buildPythonPackage rec {
   ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
   checkInputs = [
+    pytestCheckHook
     click
     pytest
     pytest-mock
@@ -99,6 +101,13 @@ buildPythonPackage rec {
     "test_summary_non_numeric_group_by"
   ];
 
+  pytestFlagsArray = [
+    "--numprocesses $NIX_BUILD_CORES"
+    "ibis/tests"
+    "ibis/backends/tests"
+    "ibis/backends/{${lib.concatStringsSep "," backends}}/tests"
+  ];
+
   preCheck = ''
     set -euo pipefail
 
@@ -121,20 +130,6 @@ buildPythonPackage rec {
     export PYTEST_BACKENDS="${backendsString}"
   '';
 
-  checkPhase = ''
-    set -euo pipefail
-
-    runHook preCheck
-
-    pytest --numprocesses auto \
-      ibis/tests \
-      ibis/backends/tests \
-      ibis/backends/{${lib.concatStringsSep "," backends}}/tests \
-      -k '${lib.concatMapStringsSep " and " (test: "not ${test}") disabledTests}'
-
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "ibis" ] ++ (map (backend: "ibis.backends.${backend}") backends);
 
   meta = with lib; {

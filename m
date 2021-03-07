From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/79] pythonPackages.ibis-framework: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:20 +0000
Message-ID: <115365.patch.6440475a79be@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/6440475a79be77ebd7c4c2e4cdf351c6dcc62050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix   | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 1627159e6fbd..723a0032b6cc 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -4,7 +4,7 @@
 , numpy
 , pandas
 , pyarrow
-, pytest
+, pytestCheckHook
 , pytz
 , regex
 , requests
@@ -46,15 +46,18 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "ibis"
   ];
 
   # ignore tests which require test dataset, or frameworks not available
-  checkPhase = ''
-    pytest ibis \
-      --ignore=ibis/tests/all \
-      --ignore=ibis/{sql,spark}
-  '';
+  disabledTestPaths = [
+    "ibis/tests/all"
+    "ibis/{sql,spark}"
+  ];
 
   meta = with lib; {
     description = "Productivity-centric Python Big Data Framework";

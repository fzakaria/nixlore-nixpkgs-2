From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/81] pythonPackages.celery: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 01:13:04 +0000
Message-ID: <115303.patch.d29bd878b568@nixpkgs.nixlore.dev>
In-Reply-To: <115303@nixpkgs.nixlore.dev>
References: <115303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115303/commits/d29bd878b568606abe8fa167ac07d52b53ca9ed0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/celery/default.nix         | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index f0fe81f85e28..0be84b8c6a47 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -1,6 +1,6 @@
 { lib, buildPythonPackage, fetchPypi
 , billiard, click, click-didyoumean, click-plugins, click-repl, kombu, pytz, vine
-, boto3, case, moto, pytest, pytest-celery, pytest-subtests, pytest-timeout
+, boto3, case, moto, pytestCheckHook, pytest-celery, pytest-subtests, pytest-timeout
 }:
 
 buildPythonPackage rec {
@@ -19,20 +19,26 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ billiard click click-didyoumean click-plugins click-repl kombu pytz vine ];
 
-  checkInputs = [ boto3 case moto pytest pytest-celery pytest-subtests pytest-timeout ];
+  checkInputs = [ boto3 case moto pytestCheckHook pytest-celery pytest-subtests pytest-timeout ];
 
   # ignore test that's incompatible with pytest5
   # test_eventlet touches network
   # test_mongodb requires pymongo
   # test_multi tries to create directories under /var
-  checkPhase = ''
-    pytest -k 'not restore_current_app_fallback and not msgpack and not on_apply and not pytest' \
-      --ignore=t/unit/contrib/test_pytest.py \
-      --ignore=t/unit/concurrency/test_eventlet.py \
-      --ignore=t/unit/bin/test_multi.py \
-      --ignore=t/unit/apps/test_multi.py \
-      --ignore=t/unit/backends/test_mongodb.py
-  '';
+  disabledTestPaths = [
+    "t/unit/contrib/test_pytest.py"
+    "t/unit/concurrency/test_eventlet.py"
+    "t/unit/bin/test_multi.py"
+    "t/unit/apps/test_multi.py"
+    "t/unit/backends/test_mongodb.py"
+  ];
+
+  disabledTests = [
+    "restore_current_app_fallback"
+    "msgpack"
+    "on_apply"
+    "pytest"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/celery/celery/";

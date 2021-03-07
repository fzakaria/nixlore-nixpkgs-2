From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/79] pythonPackages.streamz: switch to pytestCheckHook
Date: Sun, 07 Mar 2021 21:01:54 +0000
Message-ID: <115365.patch.0d89b0b60606@nixpkgs.nixlore.dev>
In-Reply-To: <115365@nixpkgs.nixlore.dev>
References: <115365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115365/commits/0d89b0b60606a1433f7e96e8c5dcb5e4b203559d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/streamz/default.nix          | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index 62e71bd2fd1c..9c35f7ce46f4 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -4,7 +4,7 @@
 , flaky
 , graphviz
 , networkx
-, pytest
+, pytestCheckHook
 , requests
 , six
 , toolz
@@ -35,19 +35,22 @@ buildPythonPackage rec {
     distributed
     flaky
     graphviz
-    pytest
+    pytestCheckHook
     requests
   ];
 
   disabled = pythonOlder "3.6";
 
+  pytestFlagsArray = [
+    "--deselect=streamz/tests/test_sources.py::test_tcp_async"
+    "--deselect=streamz/tests/test_sources.py::test_tcp"
+  ];
+
   # Disable test_tcp_async because fails on sandbox build
   # disable kafka tests
-  checkPhase = ''
-    pytest --deselect=streamz/tests/test_sources.py::test_tcp_async \
-      --deselect=streamz/tests/test_sources.py::test_tcp \
-      --ignore=streamz/tests/test_kafka.py
-  '';
+  disabledTestPaths = [
+    "streamz/tests/test_kafka.py"
+  ];
 
   meta = with lib; {
     description = "Pipelines to manage continuous streams of data";

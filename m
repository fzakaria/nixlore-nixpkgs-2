From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.streamz: 0.6.2 -> 0.6.3
Date: Sun, 31 Oct 2021 01:26:16 +0000
Message-ID: <143924.patch.57a79b3ddfa1@nixpkgs.nixlore.dev>
In-Reply-To: <143924@nixpkgs.nixlore.dev>
References: <143924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143924/commits/57a79b3ddfa1a96127cd8537afa27a3930cc0fcf
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

convert to pytestCheckHook, add patch to fix tests against
distributed-2021.10.0
---
 .../python-modules/streamz/default.nix        | 38 +++++++++++--------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index 2b327174524d..cc86c9c7df38 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -7,7 +7,7 @@
 , flaky
 , graphviz
 , networkx
-, pytest
+, pytestCheckHook
 , requests
 , six
 , toolz
@@ -18,18 +18,20 @@
 
 buildPythonPackage rec {
   pname = "streamz";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "04446ece273c041506b1642bd3d8380367a8372196be4d6d6d03faafadc590b2";
+    sha256 = "0vvyk9khxryqb0c0ji2fyy1gxchm5ky2v80zyl5h4i65saapa1nk";
   };
 
   patches = [
-    # Fix apply import from dask
+    # remove with next bump
     (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/python-streamz/streamz/pull/423.patch";
-      sha256 = "sha256-CR+uRvzaFu9WQ633tbvX3gAnudhlVN6VvmxKiR37diw=";
+      name = "fix-tests-against-distributed-2021.10.0.patch";
+      url = "https://github.com/python-streamz/streamz/commit/5bd3bc4d305ff40c740bc2550c8491be9162778a.patch";
+      sha256 = "1xzxcbf7yninkyizrwm3ahqk6ij2fmh0454iqjx2n7mmzx3sazx7";
+      includes = ["streamz/tests/test_dask.py"];
     })
   ];
 
@@ -42,24 +44,28 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
+    pytestCheckHook
     confluent-kafka
     distributed
     flaky
     graphviz
-    pytest
     requests
   ];
 
-  disabled = pythonOlder "3.6";
+  disabledTests = [
+    # test_tcp_async fails on sandbox build
+    "test_tcp_async"
+    "test_tcp"
+    "test_partition_timeout"
+    # flaky
+    "test_from_iterable_backpressure"
+  ];
+  disabledTestPaths = [
+    # disable kafka tests
+    "streamz/tests/test_kafka.py"
+  ];
 
-  # Disable test_tcp_async because fails on sandbox build
-  # disable kafka tests
-  checkPhase = ''
-    pytest --deselect=streamz/tests/test_sources.py::test_tcp_async \
-      --deselect=streamz/tests/test_sources.py::test_tcp \
-      --deselect=streamz/tests/test_core.py::test_partition_timeout \
-      --ignore=streamz/tests/test_kafka.py
-  '';
+  disabled = pythonOlder "3.6";
 
   meta = with lib; {
     description = "Pipelines to manage continuous streams of data";

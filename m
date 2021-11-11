From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.streamz: 0.6.2 -> 0.6.3
Date: Thu, 11 Nov 2021 13:13:36 +0000
Message-ID: <145484.patch.2e8801ed47e9@nixpkgs.nixlore.dev>
In-Reply-To: <145484@nixpkgs.nixlore.dev>
References: <145484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145484/commits/2e8801ed47e97809e2ae6156892661cff59396e1
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

convert to pytestCheckHook, add patch to fix tests against
distributed-2021.10.0
---
 .../python-modules/streamz/default.nix        | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/streamz/default.nix b/pkgs/development/python-modules/streamz/default.nix
index ee96efe5e01f..bb3e2b68cb14 100644
--- a/pkgs/development/python-modules/streamz/default.nix
+++ b/pkgs/development/python-modules/streamz/default.nix
@@ -14,6 +14,7 @@
 , toolz
 , tornado
 , zict
+, fetchpatch
 }:
 
 buildPythonPackage rec {
@@ -28,6 +29,16 @@ buildPythonPackage rec {
     sha256 = "sha256-0wZ1ldLFRAIL9R+gLfwsFbL+gvdORAkYWNjnDmeafm8=";
   };
 
+  patches = [
+    # remove with next bump
+    (fetchpatch {
+      name = "fix-tests-against-distributed-2021.10.0.patch";
+      url = "https://github.com/python-streamz/streamz/commit/5bd3bc4d305ff40c740bc2550c8491be9162778a.patch";
+      sha256 = "1xzxcbf7yninkyizrwm3ahqk6ij2fmh0454iqjx2n7mmzx3sazx7";
+      includes = ["streamz/tests/test_dask.py"];
+    })
+  ];
+
   propagatedBuildInputs = [
     networkx
     six
@@ -46,22 +57,23 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [
+    "streamz"
+  ];
+
   disabledTests = [
-    # Disable test_tcp_async because fails on sandbox build
-    "test_partition_timeout"
+    # test_tcp_async fails on sandbox build
     "test_tcp_async"
     "test_tcp"
+    "test_partition_timeout"
+    # flaky
+    "test_from_iterable_backpressure"
   ];
-
   disabledTestPaths = [
-    # Disable kafka tests
+    # disable kafka tests
     "streamz/tests/test_kafka.py"
   ];
 
-  pythonImportsCheck = [
-    "streamz"
-  ];
-
   meta = with lib; {
     description = "Pipelines to manage continuous streams of data";
     homepage = "https://github.com/python-streamz/streamz";

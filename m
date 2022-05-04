From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pylint: 2.13.5 -> 2.13.8
Date: Wed, 04 May 2022 12:20:08 +0000
Message-ID: <171523.patch.80de646c9465@nixpkgs.nixlore.dev>
In-Reply-To: <171523@nixpkgs.nixlore.dev>
References: <171523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171523/commits/80de646c9465ec3977e3accefd713645d5456d00
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylint/default.nix          | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index dda915bb7ef3..b5e2cf098a42 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "pylint";
-  version = "2.13.5";
+  version = "2.13.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.6.2";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-FB99vmUtoTc0cTjDUSbx80Tesh0vASigSpPktrDYk08=";
+    sha256 = "sha256-43L6G15zXGgQeWLdJgzNeAX9rVdRbQP/HS3ec4uAg/E=";
   };
 
   nativeBuildInputs = [
@@ -74,14 +74,14 @@ buildPythonPackage rec {
   '';
 
   disabledTestPaths = [
-    # tests miss multiple input files
-    # FileNotFoundError: [Errno 2] No such file or directory
+    # Tests fail due to missing input files with error message:
+    # FileNotFoundError: [Errno 2] No such file or directory: ...
     "tests/pyreverse/test_writer.py"
-  ];
-
-  disabledTests = lib.optionals stdenv.isDarwin [
-    "test_parallel_execution"
-    "test_py3k_jobs_option"
+  ] ++ lib.optionals stdenv.isDarwin [
+    # Fail with error message:
+    # 'timeout' not found in `markers` configuration option
+    "tests/checkers/unittest_refactoring.py"
+    "tests/test_regr.py"
   ];
 
   meta = with lib; {

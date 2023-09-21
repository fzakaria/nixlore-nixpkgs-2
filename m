From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.mypy: disable FPU tests on i686
Date: Thu, 21 Sep 2023 03:25:17 +0000
Message-ID: <256432.patch.0f9f280bac34@nixpkgs.nixlore.dev>
In-Reply-To: <256432@nixpkgs.nixlore.dev>
References: <256432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256432/commits/0f9f280bac34e5cdc0be3e7e00b0123e9a4a4bd7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change x87 FPU tests fail for minor precision difference as:

    AssertionError: actual for 1.7976931348623157e+308: 1.3407807929942597e+154,
                    expected 1.3407807929942596e+154 (diff)

    FAILED mypyc/test/test_run.py::TestRun::run-floats.test::testFloatOps
    FAILED mypyc/test/test_run.py::TestRun::run-math.test::testMathOps
---
 pkgs/development/python-modules/mypy/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index 0528aeaec52b..802df427d97c 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -121,6 +121,16 @@ buildPythonPackage rec {
     "mypy/test/testpep561.py"
   ];
 
+  disabledTests = lib.optionals stdenv.hostPlatform.isi686 [
+    # i686's x86 arithmetics are not stable with default
+    # -mfpmath=387. As a result tests fail as:
+    #   AssertionError: actual for 1.7976931348623157e+308: 1.3407807929942597e+154,
+    #                   expected 1.3407807929942596e+154 (diff)
+    # Just skip the tests.
+    "testFloatOps"
+    "testMathOps"
+  ];
+
   meta = with lib; {
     description = "Optional static typing for Python";
     homepage = "https://www.mypy-lang.org";

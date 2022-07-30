From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.icontract: 2.6.1 -> 2.6.2
Date: Sat, 30 Jul 2022 09:26:06 +0000
Message-ID: <183940.patch.6fda0ebc8c9c@nixpkgs.nixlore.dev>
In-Reply-To: <183940@nixpkgs.nixlore.dev>
References: <183940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183940/commits/6fda0ebc8c9c3b5313e6e6374dfc6b05626a273e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/icontract/default.nix      | 32 +++++++++++--------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
index 7b7d20ce17f0..2ddcc006f862 100644
--- a/pkgs/development/python-modules/icontract/default.nix
+++ b/pkgs/development/python-modules/icontract/default.nix
@@ -15,19 +15,23 @@
 , astor
 , numpy
 , asyncstdlib
+, fetchpatch
+, deal
+, pythonAtLeast
 }:
 
 buildPythonPackage rec {
   pname = "icontract";
-  version = "2.6.1";
+  version = "2.6.2";
   format = "setuptools";
+
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "Parquery";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-QyuegyjVyRLQS0DjBJXpTDNeBM7LigGJ5cztVOO7e3Y=";
+    hash = "sha256-NUgMt/o9EpSQyOiAhYBVJtQKJn0Pd2lI45bKlo2z7mk=";
   };
 
   preCheck = ''
@@ -37,33 +41,35 @@ buildPythonPackage rec {
     export ICONTRACT_SLOW=1
   '';
 
-
   propagatedBuildInputs = [
     asttokens
     typing-extensions
   ];
 
   checkInputs = [
-    pytestCheckHook
-    yapf
+    astor
+    asyncstdlib
     docutils
-    pygments
     dpcontracts
-    tabulate
+    numpy
+    pytestCheckHook
     py-cpuinfo
+    pygments
+    tabulate
     typeguard
-    astor
-    numpy
-    asyncstdlib
+    yapf
+  ] ++ lib.optionals (pythonOlder "3.10") [
+    deal
   ];
 
   disabledTestPaths = [
-    # needs an old version of deal to comply with the tests
-    # see https://github.com/Parquery/icontract/issues/244
-    "tests_with_others/test_deal.py"
     # mypy decorator checks don't pass. For some reaseon mypy
     # doesn't check the python file provided in the test.
     "tests/test_mypy_decorators.py"
+  ] ++ lib.optionals (pythonAtLeast "3.10") [
+    # test requires deal which is not compatible with python 3.10 due to
+    # pyschemes dependency
+    "tests_with_others/test_deal.py"
   ];
 
   pythonImportsCheck = [ "icontract" ];

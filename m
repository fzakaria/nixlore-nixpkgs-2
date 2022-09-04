From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdoc: init at 12.0.2
Date: Sun, 04 Sep 2022 19:59:42 +0000
Message-ID: <189770.patch.7406f167cf15@nixpkgs.nixlore.dev>
In-Reply-To: <189770@nixpkgs.nixlore.dev>
References: <189770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189770/commits/7406f167cf1554c133a17a3f1e2a6c1af8230b4f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f3abbd21df1a7d139d25cfba11be7dba0d0d418)
---
 .../python-modules/pdoc/default.nix           | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/pdoc/default.nix

diff --git a/pkgs/development/python-modules/pdoc/default.nix b/pkgs/development/python-modules/pdoc/default.nix
new file mode 100644
index 000000000000..2572b8c04611
--- /dev/null
+++ b/pkgs/development/python-modules/pdoc/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, pythonOlder
+, fetchPypi
+, fetchFromGitHub
+, jinja2
+, pygments
+, markupsafe
+, astunparse
+, pytestCheckHook
+, hypothesis
+}:
+
+buildPythonPackage rec {
+  pname = "pdoc";
+  version = "12.0.2";
+  disabled = pythonOlder "3.7";
+
+  # the Pypi version does not include tests
+  src = fetchFromGitHub {
+    owner = "mitmproxy";
+    repo = "pdoc";
+    rev = "v${version}";
+    sha256 = "FVfPO/QoHQQqg7QU05GMrrad0CbRR5AQVYUpBhZoRi0=";
+  };
+
+  propagatedBuildInputs = [
+    jinja2
+    pygments
+    markupsafe
+  ] ++ lib.optional (pythonOlder "3.9") astunparse;
+
+  checkInputs = [
+    pytestCheckHook
+    hypothesis
+  ];
+  disabledTests = [
+    # Failing "test_snapshots" parametrization: Output does not match the stored snapshot
+    # This test seems to be sensitive to ordering of dictionary items and the version of dependencies.
+    # the only difference between the stored snapshot and the produced documentation is a debug javascript comment
+    "html-demopackage_dir"
+  ];
+  pytestFlagsArray = [
+    ''-m "not slow"'' # skip tests marked slow
+  ];
+
+  pythonImportsCheck = [ "pdoc" ];
+
+  meta = with lib; {
+    homepage = "https://pdoc.dev/";
+    description = "API Documentation for Python Projects";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de0a92c240d4..56e65945a9bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6266,6 +6266,8 @@ in {
 
   pdm-pep517 = callPackage ../development/python-modules/pdm-pep517 { };
 
+  pdoc = callPackage ../development/python-modules/pdoc { };
+
   pdoc3 = callPackage ../development/python-modules/pdoc3 { };
 
   peaqevcore = callPackage ../development/python-modules/peaqevcore { };

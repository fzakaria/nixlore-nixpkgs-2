From: "Samuel W. Flint" <swflint@flintfam.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pytest-codeblocks: init at 0.16.1
Date: Thu, 20 Apr 2023 13:39:55 +0000
Message-ID: <227266.patch.ab63a0bd1b0c@nixpkgs.nixlore.dev>
In-Reply-To: <227266@nixpkgs.nixlore.dev>
References: <227266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227266/commits/ab63a0bd1b0c783195091edec4da118c46acc380
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pytest-codeblocks/default.nix             | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-codeblocks/default.nix

diff --git a/pkgs/development/python-modules/pytest-codeblocks/default.nix b/pkgs/development/python-modules/pytest-codeblocks/default.nix
new file mode 100644
index 000000000000..875edb06e984
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-codeblocks/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pytest
+, pytest-cov
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-codeblocks";
+  version = "0.16.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "nschloe";
+    repo = "pytest-codeblocks";
+    rev = "v${version}";
+    hash = "sha256-mFZ2F31d2irjrXgYS9WufBAXFzdmn9YOXM9zDP5tndY=";
+  };
+
+  propagatedBuildInputs = [
+    pytest
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "pytest_codeblocks" ];
+
+  checkInputs = [
+    pytest-cov
+  ];
+
+  pytestFlagsArray = [
+    "-p"
+    "pytester"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTestPaths = [
+    "tests/test_shell.py" # Requires shell usage
+  ];
+
+  meta = {
+    homepage = "https://github.com/nschloe/pytest-codeblocks";
+    changelog = "https://github.com/nschloe/pytest-codeblocks/releases/tag/v${version}";
+    description = "Test code blocks in your READMEs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ swflint ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a63f8797aacc..abbd0184494e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7512,6 +7512,8 @@ self: super: with self; {
 
   pytest-mockito = callPackage ../development/python-modules/pytest-mockito { };
 
+  pytest-codeblocks = callPackage ../development/python-modules/pytest-codeblocks { };
+
   python-codon-tables = callPackage ../development/python-modules/python-codon-tables { };
 
   python-creole = callPackage ../development/python-modules/python-creole { };

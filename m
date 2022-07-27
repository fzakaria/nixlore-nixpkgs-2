From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python310Packages.pytest-pypi: init at 2022.7.24
Date: Wed, 27 Jul 2022 09:50:02 +0000
Message-ID: <183086.patch.c385931d304c@nixpkgs.nixlore.dev>
In-Reply-To: <183086@nixpkgs.nixlore.dev>
References: <183086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183086/commits/c385931d304c1b40571cee5eee22951f0f7db277
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-pypi/default.nix    | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-pypi/default.nix

diff --git a/pkgs/development/python-modules/pytest-pypi/default.nix b/pkgs/development/python-modules/pytest-pypi/default.nix
new file mode 100644
index 000000000000..1cb42b63a9bd
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-pypi/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, six
+, flask
+, pytest
+, importlib-metadata
+, distlib
+, pytestCheckHook
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-pypi";
+  version = "2022.7.24";
+
+  src = fetchFromGitHub {
+    owner = "pypa";
+    repo = "pipenv";
+    rev = "v${version}";
+    sha256 = "sha256-vxJ6AcBGM2+s97h8fbYHuQ4EesdZdDcrKgGljIuUG2A=";
+  };
+
+  sourceRoot = "source/tests/pytest-pypi";
+
+  propagatedBuildInputs = [
+    flask
+    pytest
+    importlib-metadata
+    six
+  ];
+
+  checkInputs = [
+    distlib
+    requests
+  ];
+
+  # Doesn't include any tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pytest_pypi" ];
+
+  meta = with lib; {
+    description = "Easily test your HTTP library against a local copy of pypi";
+    homepage = "https://github.com/pypa/pipenv/tests/pytest-pypi";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3749a2955ec3..4519f04c9a6a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8431,6 +8431,8 @@ in {
 
   pytest-pylint = callPackage ../development/python-modules/pytest-pylint { };
 
+  pytest-pypi = callPackage ../development/python-modules/pytest-pypi { };
+
   pytest-qt = callPackage ../development/python-modules/pytest-qt { };
 
   pytest-quickcheck = callPackage ../development/python-modules/pytest-quickcheck { };

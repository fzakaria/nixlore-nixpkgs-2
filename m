From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3.pkgs.pytest-harvest: init at 1.10.4
Date: Tue, 18 Oct 2022 07:26:48 +0000
Message-ID: <196550.patch.e09d95cca7eb@nixpkgs.nixlore.dev>
In-Reply-To: <196550@nixpkgs.nixlore.dev>
References: <196550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196550/commits/e09d95cca7eb2a821d1d747ea89768021b61d2c3
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-harvest/default.nix | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-harvest/default.nix

diff --git a/pkgs/development/python-modules/pytest-harvest/default.nix b/pkgs/development/python-modules/pytest-harvest/default.nix
new file mode 100644
index 000000000000..6cd8f97bf7e0
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-harvest/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, decopatch
+, makefun
+, setuptools-scm
+, pytest
+, pytestCheckHook
+, pytest-cases
+, pandas
+, tabulate
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-harvest";
+  version = "1.10.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "+A1ylYw0lRHOtf+oolphZtHsarz93CNpBAjzG5ancSQ=";
+  };
+
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    decopatch
+    makefun
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cases
+    pandas
+    tabulate
+  ];
+
+  pythonImportsCheck = [
+    "pytest_harvest"
+  ];
+
+  postPatch = ''
+    # Not actually needed?
+    substituteInPlace setup.cfg \
+      --replace "pytest-runner" ""
+
+    # Defining 'pytest_plugins' in a non-top-level conftest is no longer supported.
+    # https://github.com/smarie/python-pytest-harvest/pull/62
+    mv pytest_harvest/tests/conftest.py .
+  '';
+
+  meta = with lib; {
+    description = "Library for creating step-wise/incremental tests in pytest";
+    homepage = "https://github.com/smarie/python-pytest-harvest";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8517b61116ab..db9ebb5c2ca3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8978,6 +8978,8 @@ self: super: with self; {
 
   pytest-golden = callPackage ../development/python-modules/pytest-golden { };
 
+  pytest-harvest = callPackage ../development/python-modules/pytest-harvest { };
+
   pytest-helpers-namespace = callPackage ../development/python-modules/pytest-helpers-namespace { };
 
   pytest-html = callPackage ../development/python-modules/pytest-html { };

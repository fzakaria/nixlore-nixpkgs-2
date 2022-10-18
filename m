From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.pytest-steps: init at 1.8.0
Date: Tue, 18 Oct 2022 07:26:49 +0000
Message-ID: <196550.patch.f64e81e630a5@nixpkgs.nixlore.dev>
In-Reply-To: <196550@nixpkgs.nixlore.dev>
References: <196550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196550/commits/f64e81e630a51ae164c5807a040a95ab9d375e40
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-steps/default.nix   | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytest-steps/default.nix

diff --git a/pkgs/development/python-modules/pytest-steps/default.nix b/pkgs/development/python-modules/pytest-steps/default.nix
new file mode 100644
index 000000000000..0d9d975294a3
--- /dev/null
+++ b/pkgs/development/python-modules/pytest-steps/default.nix
@@ -0,0 +1,65 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, makefun
+, wrapt
+, setuptools-scm
+, pytest
+, pytestCheckHook
+, pytest-cases
+, pytest-harvest
+, pandas
+, tabulate
+}:
+
+buildPythonPackage rec {
+  pname = "pytest-steps";
+  version = "1.8.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0hDfvTS9o8MY3RDRdkqQ3ttdlFuHNMP1kUqHFA5kIhc=";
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
+    makefun
+    wrapt
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-cases
+    pytest-harvest
+    pandas
+    tabulate
+  ];
+
+  pythonImportsCheck = [
+    "pytest_steps"
+  ];
+
+  postPatch = ''
+    # Not actually needed?
+    substituteInPlace setup.cfg \
+      --replace "pytest-runner" ""
+
+    # Defining 'pytest_plugins' in a non-top-level conftest is no longer supported.
+    # https://github.com/smarie/python-pytest-steps/pull/54
+    mv pytest_steps/tests/conftest.py .
+  '';
+
+  meta = with lib; {
+    description = "Library for creating step-wise/incremental tests in pytest";
+    homepage = "https://github.com/smarie/python-pytest-steps";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index db9ebb5c2ca3..fa89e522c064 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9062,6 +9062,8 @@ self: super: with self; {
     sanic = self.sanic.override { doCheck = false; };
   };
 
+  pytest-steps = callPackage ../development/python-modules/pytest-steps { };
+
   pytest-server-fixtures = callPackage ../development/python-modules/pytest-server-fixtures { };
 
   pytest-services = callPackage ../development/python-modules/pytest-services { };

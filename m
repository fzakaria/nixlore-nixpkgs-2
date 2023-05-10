From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] added rsconnect-python and rsconnect-jupyter
Date: Wed, 10 May 2023 02:34:58 +0000
Message-ID: <230987.patch.f9fdac09b061@nixpkgs.nixlore.dev>
In-Reply-To: <230987@nixpkgs.nixlore.dev>
References: <230987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230987/commits/f9fdac09b061e4b70dff1b60aa1884e7148c4f86
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/rsconnect-python/default.nix    | 66 ++++++++++++++++
 .../rsconnect-jupyter/default.nix             | 76 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/development/libraries/rsconnect-python/default.nix
 create mode 100644 pkgs/development/python-modules/rsconnect-jupyter/default.nix

diff --git a/pkgs/development/libraries/rsconnect-python/default.nix b/pkgs/development/libraries/rsconnect-python/default.nix
new file mode 100644
index 000000000000..956327f82609
--- /dev/null
+++ b/pkgs/development/libraries/rsconnect-python/default.nix
@@ -0,0 +1,66 @@
+{ lib
+, stdenv
+, python3Packages
+, fetchFromGitHub
+, python
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "rsconnect-python";
+  version = "1.16.0";
+  format = "pyproject";
+  disabled = python3Packages.pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "rsconnect-python";
+    rev = "${version}";
+    hash = "sha256-DWfr2baGfAp6CdDS/cCinG12XBGoViwEFkxW8zPT86Q=";
+  };
+
+  SETUPTOOLS_SCM_PRETEND_VERSION = version;
+
+  postPatch = ''
+    substituteInPlace setup.py --replace 'semver>=2.0.0,<3.0.0' 'semver>=2.0.0'
+  '';
+
+  nativeBuildInputs = with python3Packages; [
+    setuptools
+    setuptools_scm
+    toml
+    wheel
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    six
+    click
+    pip
+    semver
+    pyjwt
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest
+    httpretty
+    nbconvert
+    ipykernel
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+    # Needed to avoid /homeless-shelter error
+    export HOME=$(mktemp -d)
+    pytest tests/
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://docs.posit.co/rsconnect-python";
+    description = "The rsconnect-python CLI";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/rsconnect-jupyter/default.nix b/pkgs/development/python-modules/rsconnect-jupyter/default.nix
new file mode 100644
index 000000000000..9a9a56756e5c
--- /dev/null
+++ b/pkgs/development/python-modules/rsconnect-jupyter/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, stdenv
+, rsconnect-python
+, pythonOlder
+, buildPythonPackage
+, fetchFromGitHub
+# setup requires
+, setuptools
+# install requires
+#, rsconnect-python
+, notebook
+, nbformat
+, nbconvert
+, six
+, ipython
+
+# checks require
+, pytest
+, black
+, mock
+, python
+}:
+
+buildPythonPackage rec {
+  pname = "rsconnect-jupyter";
+  version = "1.8.0";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "rstudio";
+    repo = "rsconnect-jupyter";
+    rev = "${version}";
+    hash = "sha256-3x4j9Ud6H0eNgc9bhwbQyBRZgCBb7Fgm0lpJUc1EUSE=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  propagatedBuildInputs = [
+    rsconnect-python
+    notebook
+    nbformat
+    nbconvert
+    six
+    ipython
+  ];
+
+  nativeCheckInputs = [
+    pytest
+    black
+    mock
+  ];
+
+  # Disable test_managers which import asyncmock, now defunct
+  # can reenable once upstream updates
+  checkPhase = ''
+    runHook preCheck
+    pytest tests/ --ignore=tests/test_managers.py
+    runHook postCheck
+  '';
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "rsconnect_jupyter" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/rstudio/py-htmltools";
+    changelog = "https://github.com/rstudio/py-htmltools/blob/main/CHANGELOG.md";
+    description = "Tools for creating, manipulating, and writing HTML from Python.";
+    license = licenses.mit;
+    maintainers = with maintainers; [ nviets ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce676ce4849a..09d14ba573ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18955,6 +18955,8 @@ with pkgs;
 
   rsass = callPackage ../development/tools/misc/rsass { };
 
+  rsconnect-python = callPackage ../development/libraries/rsconnect-python { };
+
   rsonpath = callPackage ../development/tools/misc/rsonpath { };
 
   rufo = callPackage ../development/tools/rufo { };

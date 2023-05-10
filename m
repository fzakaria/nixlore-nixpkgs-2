From: "nviets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.rsconnect-jupyter: init at 1.8.0
Date: Wed, 10 May 2023 23:39:00 +0000
Message-ID: <231189.patch.88bcea0b8711@nixpkgs.nixlore.dev>
In-Reply-To: <231189@nixpkgs.nixlore.dev>
References: <231189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231189/commits/88bcea0b8711a17aa2b033695812069b67f83910
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rsconnect-jupyter/default.nix             | 78 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/rsconnect-jupyter/default.nix

diff --git a/pkgs/development/python-modules/rsconnect-jupyter/default.nix b/pkgs/development/python-modules/rsconnect-jupyter/default.nix
new file mode 100644
index 000000000000..bdd669ca9249
--- /dev/null
+++ b/pkgs/development/python-modules/rsconnect-jupyter/default.nix
@@ -0,0 +1,78 @@
+{ lib
+, stdenv
+, pythonOlder
+, buildPythonPackage
+, fetchFromGitHub
+
+# setup requires
+, setuptools
+
+# install requires
+, rsconnect-python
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
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 187ad5cb718c..ef001a194b47 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10827,6 +10827,8 @@ self: super: with self; {
 
   rsa = callPackage ../development/python-modules/rsa { };
 
+  rsconnect-jupyter = callPackage ../development/python-modules/rsconnect-jupyter { };
+
   rsconnect-python = callPackage ../development/python-modules/rsconnect-python { };
 
   rsskey = callPackage ../development/python-modules/rsskey { };

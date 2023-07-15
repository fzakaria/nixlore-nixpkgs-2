From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/46] pkgs.python3.complycube: init at 1.1.4
Date: Sat, 15 Jul 2023 22:19:18 +0000
Message-ID: <243735.patch.2b952d7d510c@nixpkgs.nixlore.dev>
In-Reply-To: <243735@nixpkgs.nixlore.dev>
References: <243735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243735/commits/2b952d7d510c745c847d6996a2add589030449a5
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/complycube/default.nix     | 46 +++++++++++++++++++
 .../complycube/3to2/default.nix               | 33 +++++++++++++
 .../python2-modules/complycube/default.nix    | 33 +++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 114 insertions(+)
 create mode 100644 pkgs/development/python-modules/complycube/default.nix
 create mode 100644 pkgs/development/python2-modules/complycube/3to2/default.nix
 create mode 100644 pkgs/development/python2-modules/complycube/default.nix

diff --git a/pkgs/development/python-modules/complycube/default.nix b/pkgs/development/python-modules/complycube/default.nix
new file mode 100644
index 000000000000..334fd3bce669
--- /dev/null
+++ b/pkgs/development/python-modules/complycube/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pyhumps
+, pytest
+, python
+, requests
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "complycube";
+  version = "1.1.4";
+  format = "wheel";
+
+  src = fetchPypi rec {
+    inherit version format;
+    pname = "complycube";
+    #extension = "whl";
+    dist = python;
+    python = "py3";
+    hash = "sha256-fpt82BfLLkma2udqRU+sUiQL85gd++RrbTKpmZVz6SE=";
+  };
+
+  nativeCheckInputs = [ pytest ];
+
+  propagatedBuildInputs = [
+    pyhumps
+    requests
+    setuptools
+  ];
+
+  checkPhase = ''
+    py.test complycube/tests
+  '';
+
+  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
+  doCheck = false;
+
+  meta = {
+    homepage = "https://complycube.com";
+    description = "Official Python client for the ComplyCube API";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ der_dennisop ];
+  };
+}
diff --git a/pkgs/development/python2-modules/complycube/3to2/default.nix b/pkgs/development/python2-modules/complycube/3to2/default.nix
new file mode 100644
index 000000000000..18e93a1ff77a
--- /dev/null
+++ b/pkgs/development/python2-modules/complycube/3to2/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "py3to2";
+  version = "1.1.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "3to2";
+    extension = "zip";
+    sha256 = "fef50b2b881ef743f269946e1090b77567b71bb9a9ce64b7f8e699b562ff685c";
+  };
+
+  nativeCheckInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test lib3to2/tests
+  '';
+
+  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
+  doCheck = false;
+
+  meta = {
+    homepage = "https://bitbucket.org/amentajo/lib3to2";
+    description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mt-caret ];
+  };
+}
diff --git a/pkgs/development/python2-modules/complycube/default.nix b/pkgs/development/python2-modules/complycube/default.nix
new file mode 100644
index 000000000000..18e93a1ff77a
--- /dev/null
+++ b/pkgs/development/python2-modules/complycube/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytest
+}:
+
+buildPythonPackage rec {
+  pname = "py3to2";
+  version = "1.1.1";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "3to2";
+    extension = "zip";
+    sha256 = "fef50b2b881ef743f269946e1090b77567b71bb9a9ce64b7f8e699b562ff685c";
+  };
+
+  nativeCheckInputs = [ pytest ];
+
+  checkPhase = ''
+    py.test lib3to2/tests
+  '';
+
+  # Test failing due to upstream issue (https://bitbucket.org/amentajo/lib3to2/issues/50/testsuite-fails-with-new-python-35)
+  doCheck = false;
+
+  meta = {
+    homepage = "https://bitbucket.org/amentajo/lib3to2";
+    description = "Refactors valid 3.x syntax into valid 2.x syntax, if a syntactical conversion is possible";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mt-caret ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c394e42aada2..1cf2793be8b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2043,6 +2043,8 @@ self: super: with self; {
 
   compiledb = callPackage ../development/python-modules/compiledb { };
 
+  complycube = callPackage ../development/python-modules/complycube { };
+
   compreffor = callPackage ../development/python-modules/compreffor { };
 
   concurrent-log-handler = callPackage ../development/python-modules/concurrent-log-handler { };

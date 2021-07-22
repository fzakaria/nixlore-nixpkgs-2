From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.prompt-toolkit: cleanup, use pytestCheckHook
Date: Thu, 22 Jul 2021 15:04:11 +0000
Message-ID: <131096.patch.a70d00f984e1@nixpkgs.nixlore.dev>
In-Reply-To: <131096@nixpkgs.nixlore.dev>
References: <131096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131096/commits/a70d00f984e17bb30cdad556b250b702da720d8e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/prompt-toolkit/1.nix       | 41 +++++++++++++++++++
 .../python-modules/prompt-toolkit/default.nix | 39 ++++++++++++++++++
 .../python-modules/prompt_toolkit/1.nix       | 38 -----------------
 .../python-modules/prompt_toolkit/default.nix | 35 ----------------
 4 files changed, 80 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/development/python-modules/prompt-toolkit/1.nix
 create mode 100644 pkgs/development/python-modules/prompt-toolkit/default.nix
 delete mode 100644 pkgs/development/python-modules/prompt_toolkit/1.nix
 delete mode 100644 pkgs/development/python-modules/prompt_toolkit/default.nix

diff --git a/pkgs/development/python-modules/prompt-toolkit/1.nix b/pkgs/development/python-modules/prompt-toolkit/1.nix
new file mode 100644
index 000000000000..e1b9695071a6
--- /dev/null
+++ b/pkgs/development/python-modules/prompt-toolkit/1.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, docopt
+, six
+, wcwidth
+, pygments
+}:
+
+buildPythonPackage rec {
+  pname = "prompt-toolkit";
+  version = "1.0.18";
+
+  src = fetchPypi {
+    pname = "prompt_toolkit";
+    inherit version;
+    sha256 = "dd4fca02c8069497ad931a2d09914c6b0d1b50151ce876bc15bde4c747090126";
+  };
+
+  propagatedBuildInputs = [ docopt six wcwidth pygments ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    "test_pathcompleter_can_expanduser"
+  ];
+
+  meta = with lib; {
+    description = "Python library for building powerful interactive command lines";
+    longDescription = ''
+      prompt_toolkit could be a replacement for readline, but it can be
+      much more than that. It is cross-platform, everything that you build
+      with it should run fine on both Unix and Windows systems. Also ships
+      with a nice interactive Python shell (called ptpython) built on top.
+    '';
+    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
+    maintainers = with maintainers; [ ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/prompt-toolkit/default.nix b/pkgs/development/python-modules/prompt-toolkit/default.nix
new file mode 100644
index 000000000000..9aed0211a956
--- /dev/null
+++ b/pkgs/development/python-modules/prompt-toolkit/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pytestCheckHook
+, six
+, wcwidth
+}:
+
+buildPythonPackage rec {
+  pname = "prompt-toolkit";
+  version = "3.0.19";
+
+  src = fetchPypi {
+    pname = "prompt_toolkit";
+    inherit version;
+    sha256 = "08360ee3a3148bdb5163621709ee322ec34fc4375099afa4bbf751e9b7b7fa4f";
+  };
+
+  propagatedBuildInputs = [ six wcwidth ];
+
+  checkInputs = [ pytestCheckHook ];
+
+  disabledTests = [
+    "test_pathcompleter_can_expanduser"
+  ];
+
+  meta = with lib; {
+    description = "Python library for building powerful interactive command lines";
+    longDescription = ''
+      prompt_toolkit could be a replacement for readline, but it can be
+      much more than that. It is cross-platform, everything that you build
+      with it should run fine on both Unix and Windows systems. Also ships
+      with a nice interactive Python shell (called ptpython) built on top.
+    '';
+    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
+    maintainers = with maintainers; [ ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/prompt_toolkit/1.nix b/pkgs/development/python-modules/prompt_toolkit/1.nix
deleted file mode 100644
index bc39a8c92297..000000000000
--- a/pkgs/development/python-modules/prompt_toolkit/1.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pytest
-, docopt
-, six
-, wcwidth
-, pygments
-}:
-
-buildPythonPackage rec {
-  pname = "prompt_toolkit";
-  version = "1.0.18";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "dd4fca02c8069497ad931a2d09914c6b0d1b50151ce876bc15bde4c747090126";
-  };
-  checkPhase = ''
-    rm prompt_toolkit/win32_types.py
-    py.test -k 'not test_pathcompleter_can_expanduser'
-  '';
-
-  checkInputs = [ pytest ];
-  propagatedBuildInputs = [ docopt six wcwidth pygments ];
-
-  meta = {
-    description = "Python library for building powerful interactive command lines";
-    longDescription = ''
-      prompt_toolkit could be a replacement for readline, but it can be
-      much more than that. It is cross-platform, everything that you build
-      with it should run fine on both Unix and Windows systems. Also ships
-      with a nice interactive Python shell (called ptpython) built on top.
-    '';
-    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/development/python-modules/prompt_toolkit/default.nix b/pkgs/development/python-modules/prompt_toolkit/default.nix
deleted file mode 100644
index 266ac3c90c30..000000000000
--- a/pkgs/development/python-modules/prompt_toolkit/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pytest
-, six
-, wcwidth
-}:
-
-buildPythonPackage rec {
-  pname = "prompt_toolkit";
-  version = "3.0.19";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "08360ee3a3148bdb5163621709ee322ec34fc4375099afa4bbf751e9b7b7fa4f";
-  };
-  checkPhase = ''
-    py.test -k 'not test_pathcompleter_can_expanduser'
-  '';
-
-  checkInputs = [ pytest ];
-  propagatedBuildInputs = [ six wcwidth ];
-
-  meta = {
-    description = "Python library for building powerful interactive command lines";
-    longDescription = ''
-      prompt_toolkit could be a replacement for readline, but it can be
-      much more than that. It is cross-platform, everything that you build
-      with it should run fine on both Unix and Windows systems. Also ships
-      with a nice interactive Python shell (called ptpython) built on top.
-    '';
-    homepage = "https://github.com/jonathanslenders/python-prompt-toolkit";
-    license = lib.licenses.bsd3;
-  };
-}

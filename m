From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.jupyter-console: rename from jupyter_console
Date: Mon, 04 Sep 2023 15:52:00 +0000
Message-ID: <253281.patch.eb85576db1c7@nixpkgs.nixlore.dev>
In-Reply-To: <253281@nixpkgs.nixlore.dev>
References: <253281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253281/commits/eb85576db1c7dcb9753f50eb03a947da08516dbc
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ilua/default.nix           |  4 +-
 .../jupyter-console/default.nix               | 76 +++++++++++++++++++
 .../python-modules/jupyter/default.nix        |  4 +-
 .../jupyter_console/default.nix               | 75 ------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 6 files changed, 82 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/development/python-modules/jupyter-console/default.nix
 delete mode 100644 pkgs/development/python-modules/jupyter_console/default.nix

diff --git a/pkgs/development/python-modules/ilua/default.nix b/pkgs/development/python-modules/ilua/default.nix
index 143f1ed035f94..9c6a7f6cb337e 100644
--- a/pkgs/development/python-modules/ilua/default.nix
+++ b/pkgs/development/python-modules/ilua/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, jupyter_console
+, jupyter-console
 , jupyter-core
 , pygments
 , termcolor
@@ -19,7 +19,7 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    jupyter_console
+    jupyter-console
     jupyter-core
     pygments
     termcolor
diff --git a/pkgs/development/python-modules/jupyter-console/default.nix b/pkgs/development/python-modules/jupyter-console/default.nix
new file mode 100644
index 0000000000000..2857e32f68db8
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-console/default.nix
@@ -0,0 +1,76 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pythonOlder
+, substituteAll
+, hatchling
+, ipykernel
+, ipython
+, jupyter-client
+, jupyter-core
+, prompt-toolkit
+, pygments
+, pyzmq
+, traitlets
+, flaky
+, pexpect
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-console";
+  version = "6.6.1";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "jupyter_console";
+    inherit version;
+    hash = "sha256-WTEhLVy8H5Vvb9YVdVteFfOJqOqmlyiNu+Q3cBdhXsw=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  postPatch = ''
+    # use wrapped executable in tests
+    substituteInPlace jupyter_console/tests/test_console.py \
+      --replace "args = ['-m', 'jupyter_console', '--colors=NoColor']" "args = ['--colors=NoColor']" \
+      --replace "cmd = sys.executable" "cmd = '${placeholder "out"}/bin/jupyter-console'" \
+      --replace "check_output([sys.executable, '-m', 'jupyter_console'," "check_output(['${placeholder "out"}/bin/jupyter-console',"
+  '';
+
+  propagatedBuildInputs = [
+    ipykernel
+    ipython
+    jupyter-client
+    jupyter-core
+    prompt-toolkit
+    pygments
+    pyzmq
+    traitlets
+  ];
+
+  pythonImportsCheck = [
+    "jupyter_console"
+  ];
+
+  nativeCheckInputs = [
+    flaky
+    pexpect
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  meta = {
+    description = "Jupyter terminal console";
+    homepage = "https://github.com/jupyter/jupyter_console";
+    changelog = "https://github.com/jupyter/jupyter_console/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/jupyter/default.nix b/pkgs/development/python-modules/jupyter/default.nix
index 818623c2513bd..b795dc9c91019 100644
--- a/pkgs/development/python-modules/jupyter/default.nix
+++ b/pkgs/development/python-modules/jupyter/default.nix
@@ -3,7 +3,7 @@
 , fetchPypi
 , notebook
 , qtconsole
-, jupyter_console
+, jupyter-console
 , nbconvert
 , ipykernel
 , ipywidgets
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "d9dc4b3318f310e34c82951ea5d6683f67bed7def4b259fafbfe4f1beb1d8e5f";
   };
 
-  propagatedBuildInputs = [ notebook qtconsole jupyter_console nbconvert ipykernel ipywidgets ];
+  propagatedBuildInputs = [ notebook qtconsole jupyter-console nbconvert ipykernel ipywidgets ];
 
   # Meta-package, no tests
   doCheck = false;
diff --git a/pkgs/development/python-modules/jupyter_console/default.nix b/pkgs/development/python-modules/jupyter_console/default.nix
deleted file mode 100644
index 91e21f91019e3..0000000000000
--- a/pkgs/development/python-modules/jupyter_console/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, pythonOlder
-, substituteAll
-, hatchling
-, ipykernel
-, ipython
-, jupyter-client
-, jupyter-core
-, prompt-toolkit
-, pygments
-, pyzmq
-, traitlets
-, flaky
-, pexpect
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "jupyter_console";
-  version = "6.6.1";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-WTEhLVy8H5Vvb9YVdVteFfOJqOqmlyiNu+Q3cBdhXsw=";
-  };
-
-  nativeBuildInputs = [
-    hatchling
-  ];
-
-  postPatch = ''
-    # use wrapped executable in tests
-    substituteInPlace jupyter_console/tests/test_console.py \
-      --replace "args = ['-m', 'jupyter_console', '--colors=NoColor']" "args = ['--colors=NoColor']" \
-      --replace "cmd = sys.executable" "cmd = '${placeholder "out"}/bin/jupyter-console'" \
-      --replace "check_output([sys.executable, '-m', 'jupyter_console'," "check_output(['${placeholder "out"}/bin/jupyter-console',"
-  '';
-
-  propagatedBuildInputs = [
-    ipykernel
-    ipython
-    jupyter-client
-    jupyter-core
-    prompt-toolkit
-    pygments
-    pyzmq
-    traitlets
-  ];
-
-  pythonImportsCheck = [
-    "jupyter_console"
-  ];
-
-  nativeCheckInputs = [
-    flaky
-    pexpect
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$TMPDIR
-  '';
-
-  meta = {
-    description = "Jupyter terminal console";
-    homepage = "https://github.com/jupyter/jupyter_console";
-    changelog = "https://github.com/jupyter/jupyter_console/releases/tag/v${version}";
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 89ad05c16de00..74a20905a574a 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -193,6 +193,7 @@ mapAliases ({
   JPype1 = jpype1; # added 2023-02-19
   jsonschema_3 = throw "jsonschema 3 is neither the latest version nor needed inside nixpkgs anymore"; # added 2023-06-28
   jupyter_client = jupyter-client; # added 2021-10-15
+  jupyter_console = jupyter-console; # added  2023-07-31
   jupyter_core = jupyter-core; # added 2023-01-05
   jupyter_server = jupyter-server; # added 2023-01-05
   jupyter-server-ydoc = jupyter-collaboration; # added 2023-07-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c34eb74a62f7..db3570dd9f61f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5603,7 +5603,7 @@ self: super: with self; {
 
   jupyter-contrib-nbextensions = callPackage ../development/python-modules/jupyter-contrib-nbextensions { };
 
-  jupyter_console = callPackage ../development/python-modules/jupyter_console { };
+  jupyter-console = callPackage ../development/python-modules/jupyter-console { };
 
   jupyter-core = callPackage ../development/python-modules/jupyter-core { };
 

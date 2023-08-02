From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pipx: remove from python3Packages
Date: Wed, 02 Aug 2023 03:39:09 +0000
Message-ID: <246699.patch.afbacacf230c@nixpkgs.nixlore.dev>
In-Reply-To: <246699@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699/commits/afbacacf230c336a835c3a759501d7b464bc992c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a CLI tool.
---
 .../python-modules/pipx/default.nix           | 85 -------------------
 .../tools/package-management/pipx/default.nix | 72 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 74 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pipx/default.nix
 create mode 100644 pkgs/tools/package-management/pipx/default.nix

diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix
deleted file mode 100644
index 5ee12b7a223d..000000000000
--- a/pkgs/development/python-modules/pipx/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ lib
-, argcomplete
-, buildPythonPackage
-, fetchFromGitHub
-, hatchling
-, importlib-metadata
-, packaging
-, pip
-, platformdirs
-, pytestCheckHook
-, pythonOlder
-, userpath
-}:
-
-buildPythonPackage rec {
-  pname = "pipx";
-  version = "1.2.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.6";
-
-  src = fetchFromGitHub {
-    owner = "pipxproject";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    hash = "sha256-lm/Q+8nNubhaUR1pUbSIoD4DEUEkK+pQvvUdWNquW4Q=";
-  };
-
-  nativeBuildInputs = [
-    hatchling
-  ];
-
-  propagatedBuildInputs = [
-    argcomplete
-    packaging
-    platformdirs
-    userpath
-  ] ++ lib.optionals (pythonOlder "3.8") [
-    importlib-metadata
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  pytestFlagsArray = [
-    "--ignore=tests/test_install_all_packages.py"
-    # start local pypi server and use in tests
-    "--net-pypiserver"
-  ];
-
-  disabledTests = [
-    # disable tests which are difficult to emulate due to shell manipulations
-    "path_warning"
-    "script_from_internet"
-    "ensure_null_pythonpath"
-    # disable tests, which require internet connection
-    "install"
-    "inject"
-    "ensure_null_pythonpath"
-    "missing_interpreter"
-    "cache"
-    "internet"
-    "run"
-    "runpip"
-    "upgrade"
-    "suffix"
-    "legacy_venv"
-    "determination"
-    "json"
-    "test_list_short"
-  ];
-
-  meta = with lib; {
-    description = "Install and run Python applications in isolated environments";
-    homepage = "https://github.com/pipxproject/pipx";
-    changelog = "https://github.com/pypa/pipx/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yshym ];
-  };
-}
diff --git a/pkgs/tools/package-management/pipx/default.nix b/pkgs/tools/package-management/pipx/default.nix
new file mode 100644
index 000000000000..f74aa3bdf4ce
--- /dev/null
+++ b/pkgs/tools/package-management/pipx/default.nix
@@ -0,0 +1,72 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "pipx";
+  version = "1.2.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "pipxproject";
+    repo = pname;
+    rev = "refs/tags/${version}";
+    hash = "sha256-lm/Q+8nNubhaUR1pUbSIoD4DEUEkK+pQvvUdWNquW4Q=";
+  };
+
+  nativeBuildInputs = with python3.pythonForBuild.pkgs; [
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    argcomplete
+    packaging
+    platformdirs
+    userpath
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pytestFlagsArray = [
+    "--ignore=tests/test_install_all_packages.py"
+    # start local pypi server and use in tests
+    "--net-pypiserver"
+  ];
+
+  disabledTests = [
+    # disable tests which are difficult to emulate due to shell manipulations
+    "path_warning"
+    "script_from_internet"
+    "ensure_null_pythonpath"
+    # disable tests, which require internet connection
+    "install"
+    "inject"
+    "ensure_null_pythonpath"
+    "missing_interpreter"
+    "cache"
+    "internet"
+    "run"
+    "runpip"
+    "upgrade"
+    "suffix"
+    "legacy_venv"
+    "determination"
+    "json"
+    "test_list_short"
+  ];
+
+  meta = with lib; {
+    description = "Install and run Python applications in isolated environments";
+    homepage = "https://github.com/pipxproject/pipx";
+    changelog = "https://github.com/pypa/pipx/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yshym ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f7d3617124f6..3a16f45ab9b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17795,7 +17795,7 @@ with pkgs;
 
   pipenv = callPackage ../development/tools/pipenv { };
 
-  pipx = with python3.pkgs; toPythonApplication pipx;
+  pipx = callPackage ../tools/package-management/pipx { };
 
   pipewire = callPackage ../development/libraries/pipewire {
     # ffmpeg depends on SDL2 which depends on pipewire by default.
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6ef2838bcb6..66001a396383 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -220,6 +220,7 @@ mapAliases ({
   pdfposter = throw "pdfposter was promoted to a top-level attribute"; # Added 2023-06-29
   pdfminer = pdfminer-six; # added 2022-05-25
   pep257 = pydocstyle; # added 2022-04-12
+  pipx = throw "pipx was promoted to a top-level attribute"; # added 2023-08-01
   poetry = throw "poetry was promoted to a top-level attribute, use poetry-core to build Python packages"; # added 2023-01-09
   poetry2conda = throw "poetry2conda was promoted to a top-level attribute"; # Added 2022-10-02
   poster3 = throw "poster3 is unmaintained and source is no longer available"; # added 2023-05-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c498ff9519a..d8643b5066a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7973,8 +7973,6 @@ self: super: with self; {
 
   pip-requirements-parser = callPackage ../development/python-modules/pip-requirements-parser { };
 
-  pipx = callPackage ../development/python-modules/pipx { };
-
   pivy = callPackage ../development/python-modules/pivy {
     inherit (pkgs.qt5) qtbase qmake;
     inherit (pkgs.libsForQt5) soqt;

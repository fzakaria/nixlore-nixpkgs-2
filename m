From: "greg-compass" <gregory.hellings@compass.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xonsh.xontribs.xontrib-*: init at various
Date: Tue, 04 Jul 2023 02:16:03 +0000
Message-ID: <241386.patch.bd38489a2079@nixpkgs.nixlore.dev>
In-Reply-To: <241386@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386/commits/bd38489a2079d15105fb8129510aa661b179dd82
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 0.14.0, Xonsh moved to including most of its basic
extension functionality in xontribs. Using the existing Xonsh wrapper,
the above listed xontrib packages can now be included with its
extraPackages argument.

xonsh.xontribs.xontrib-vox: init at 0.0.1
A plugin for the xonsh shell allowing manipulation of Python virtual
environments

xonsh.xontribs.xontrib-whole-word-jumping: init at 0.0.1
A plugin for the xonsh shell that adds additional navigation options

xonsh.xontribs.xontrib-jedi
Improved Xonsh's Python completions using jedi

xonsh.xontribs.xontrib-mpl: init at 0.0.2
Matplotlib hooks for xonsh, including 'mpl' alias that displays the current figure on the screen

xonsh.xontribs.xontrib-jupyter: init at 0.3.0
Xonsh jupyter kernel allows to run Xonsh shell code in Jupyter, JupyterLab, Euporia, etc.

xonsh.xontribs.xontrib-fish-completer: init at 0.0.1
Populate rich completions using fish and remove the default bash based completer

xonsh.xontribs.xontrib-bashisms: init at 0.0.5
Bash-like interactive mode extensions for the xonsh shell.

xonsh.xontribs.xontrib-debug-tools: init at 0.0.1
Debug tools for xonsh shell.

xonsh.xontribs.xontrib-abbrevs: init at 0.0.1
Command abbreviations. This expands input words as you type.

xonsh.xontribs.xontrib-distributed: init at 0.0.4
Dask Distributed integration for Xonsh

xonsh.xontribs.xonsh-direnv: init at 1.7.0
Direnv integration for Xonsh
---
 nixos/modules/programs/xonsh.nix              | 32 +++++++++--
 pkgs/by-name/xo/xonsh/package.nix             |  2 +
 pkgs/by-name/xo/xonsh/xontribs/default.nix    | 26 +++++++++
 .../xonsh/xontribs/xonsh-direnv/default.nix   | 45 ++++++++++++++++
 .../xontribs/xontrib-abbrevs/default.nix      | 54 +++++++++++++++++++
 .../xontribs/xontrib-bashisms/default.nix     | 47 ++++++++++++++++
 .../xontribs/xontrib-debug-tools/default.nix  | 41 ++++++++++++++
 .../xontribs/xontrib-distributed/default.nix  | 51 ++++++++++++++++++
 .../xontrib-fish-completer/default.nix        | 47 ++++++++++++++++
 .../xonsh/xontribs/xontrib-jedi/default.nix   | 54 +++++++++++++++++++
 .../xontribs/xontrib-jupyter/default.nix      | 54 +++++++++++++++++++
 .../xo/xonsh/xontribs/xontrib-vox/default.nix | 52 ++++++++++++++++++
 .../xontrib-whole-word-jumping/default.nix    | 41 ++++++++++++++
 13 files changed, 541 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
 create mode 100644 pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix

diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
index 6bf18d4ebd89..f9e22fc8f23c 100644
--- a/nixos/modules/programs/xonsh.nix
+++ b/nixos/modules/programs/xonsh.nix
@@ -5,6 +5,10 @@
 let
 
   cfg = config.programs.xonsh;
+  package = cfg.package.overridePythonAttrs (old: {
+    python3 = pkgs.python3.withPackages (ps: cfg.xontribs);
+    propagatedBuildInputs = old.propagatedBuildInputs ++ cfg.xontribs;
+  });
 
 in
 
@@ -32,6 +36,22 @@ in
         type = lib.types.lines;
       };
 
+      xontribs = lib.mkOption {
+        default = [];
+        description = ''
+          Add the listed xontribs to the package options. Available xontribs are
+          under xonsh.xontribs.
+
+          Take care in using this option along with manually defining the package
+          option above, as the two can result in conflicting sets of build dependencies.
+          This option assumes that the package option has an overridable argument
+          called `extraPackages`, so if you override the package option but also
+          intend to use this option, be sure that your resulting package still honors
+          the necessary option.
+        '';
+        example = "xontribs = with pkgs.xonsh.xontribs; [ xontrib-vox xontrib-abbrevs ];";
+      };
+
     };
 
   };
@@ -64,11 +84,13 @@ in
       ${cfg.config}
     '';
 
-    environment.systemPackages = [ cfg.package ];
-
-    environment.shells = [
-      "/run/current-system/sw/bin/xonsh"
-      "${lib.getExe cfg.package}"
+    environment.systemPackages = [
+      package
     ];
+
+    environment.shells =
+      [ "/run/current-system/sw/bin/xonsh"
+        "${lib.getExe package}"
+      ];
   };
 }
diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
index 45c14cb4f2ef..e16457389c44 100644
--- a/pkgs/by-name/xo/xonsh/package.nix
+++ b/pkgs/by-name/xo/xonsh/package.nix
@@ -7,6 +7,7 @@
   gitUpdater,
   glibcLocales,
   python3Packages,
+  python3,
 }:
 
 let
@@ -103,6 +104,7 @@ let
       python = python3Packages.python; # To the wrapper
       wrapper = callPackage ./wrapper.nix { };
       updateScript = gitUpdater { };
+      xontribs = import ./xontribs { inherit python3; };
     };
 
     meta = {
diff --git a/pkgs/by-name/xo/xonsh/xontribs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/default.nix
new file mode 100644
index 000000000000..9912a0c4cda1
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/default.nix
@@ -0,0 +1,26 @@
+{
+  python3,
+}:
+let
+  callPackage = python3.pkgs.callPackage;
+in {
+  xonsh-direnv = callPackage ./xonsh-direnv { };
+
+  xontrib-abbrevs = callPackage ./xontrib-abbrevs { };
+
+  xontrib-bashisms = callPackage ./xontrib-bashisms { };
+
+  xontrib-debug-tools = callPackage ./xontrib-debug-tools { };
+
+  xontrib-distributed = callPackage ./xontrib-distributed { };
+
+  xontrib-fish-completer = callPackage ./xontrib-fish-completer { };
+
+  xontrib-jedi = callPackage ./xontrib-jedi { };
+
+  xontrib-jupyter = callPackage ./xontrib-jupyter { };
+
+  xontrib-vox = callPackage ./xontrib-vox { };
+
+  xontrib-whole-word-jumping = callPackage ./xontrib-whole-word-jumping { };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
new file mode 100644
index 000000000000..a62d38a67ef1
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  direnv,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "xonsh-direnv";
+  version = "1.7.0";
+
+  src = fetchFromGitHub {
+    owner = "greg-hellings";
+    repo = pname;
+    rev = version;
+    hash = "sha256-LPSYUK07TQuTI+u0EmUuGL48znUfRDVGEIS/mmzcETU=";
+  };
+
+  prePatch = ''
+    substituteInPlace xontrib/direnv.xsh \
+      --replace '__direnv_post_rc()' \
+                '__direnv_post_rc(**kwargs)' \
+      --replace '__direnv_chdir(olddir: str, newdir: str)' \
+                '__direnv_chdir(olddir: str, newdir: str, **kwargs)' \
+      --replace '__direnv_postcommand(cmd: str, rtn: int, out: str or None, ts: list)' \
+                '__direnv_postcommand(cmd: str, rtn: int, out: str or None, ts: list, **kwargs)'
+  '';
+
+  propagatedBuildInputs = [
+    direnv
+  ];
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  meta = with lib; {
+    description = "Direnv support for Xonsh";
+    homepage = "https://github.com/74th/xonsh-direnv/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
new file mode 100644
index 000000000000..995b791ddc1e
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-abbrevs/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  setuptools,
+  poetry-core,
+  prompt-toolkit,
+  pytestCheckHook,
+  xonsh
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-abbrevs";
+  version = "0.0.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-abbrevs";
+    rev = version;
+    hash = "sha256-DrZRIU5mzu8RUzm0jak/Eo12wbvWYusJpmqgIAVwe00=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5", ' ""
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    prompt-toolkit
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Command abbreviations. This expands input words as you type.";
+    homepage = "https://github.com/xonsh/xontrib-abbrevs";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
new file mode 100644
index 000000000000..2d62fc90edf6
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-bashisms/default.nix
@@ -0,0 +1,47 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  setuptools,
+  pytestCheckHook,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-bashisms";
+  version = "0.0.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-bashisms";
+    rev = version;
+    hash = "sha256-R1DCGMrRCJLnz/QMk6QB8ai4nx88vvyPdaCKg3od5/I=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5"' ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Bash-like interactive mode extensions for the xonsh shell. ";
+    homepage = "https://github.com/xonsh/xontrib-bashisms";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
new file mode 100644
index 000000000000..af7132b8e9e7
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-debug-tools/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  pytestCheckHook,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-debug-tools";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-debug-tools";
+    rev = version;
+    hash = "sha256-Z8AXKk94NxmF5rO2OMZzNX0GIP/Vj+mOtYUaifRX1cw=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5"' ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Debug tools for xonsh shell.";
+    homepage = "https://github.com/xonsh/xontrib-debug-tools";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
new file mode 100644
index 000000000000..6e324570097e
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-distributed/default.nix
@@ -0,0 +1,51 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  distributed,
+  poetry-core,
+  pytestCheckHook,
+  xonsh
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-distributed";
+  version = "0.0.4";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-distributed";
+    rev = "v${version}";
+    hash = "sha256-Hb7S3PqHi0w6zb9ki8ADMtgdYVv8O5WQZMgJzKF74qE=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'xonsh = ">=0.12"' ""
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    distributed
+  ];
+
+  # v0.0.4 has no tests associated with it
+  doCheck = false;
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Dask Distributed integration for Xonsh";
+    homepage = "https://github.com/xonsh/xontrib-distributed";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
new file mode 100644
index 000000000000..09273035ca23
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer/default.nix
@@ -0,0 +1,47 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  pytestCheckHook,
+  pytest-subprocess,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-fish-completer";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-fish-completer";
+    rev = version;
+    hash = "sha256-PhhdZ3iLPDEIG9uDeR5ctJ9zz2+YORHBhbsiLrJckyA=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5"' ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  disabledTests = [
+    "test_interpreter"
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+    pytest-subprocess
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Populate rich completions using fish and remove the default bash based completer";
+    homepage = "https://github.com/xonsh/xontrib-fish-completer";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
new file mode 100644
index 000000000000..0d2fee69667e
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jedi/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  jedi,
+  poetry-core,
+  pytestCheckHook,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-jedi";
+  version = "0.1.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-jedi";
+    rev = "v${version}";
+    hash = "sha256-bHVSIN+V4dhKPgNURkvMQyAbz49gEgYtJ1LqDLo0wYY=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'xonsh = ">=0.12"' ""
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    jedi
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    substituteInPlace tests/test_jedi.py \
+      --replace "/usr/bin" "${jedi}/bin"
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Xonsh Python mode completions using jedi";
+    homepage = "https://github.com/xonsh/xontrib-jedi";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
new file mode 100644
index 000000000000..afa10d696988
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-jupyter/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  pkgs,
+
+  jupyter-client,
+  poetry-core,
+  pytestCheckHook,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-jupyter";
+  version = "0.3.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "greg-hellings";
+    repo = "xontrib-jupyter";
+    # https://github.com/xonsh/xontrib-jupyter/pull/37
+    rev = "add_kwargs";
+    hash = "sha256-12IMDUIoW265asXrw8sikfWFFWZXPAF54fQr2lSjZVk=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'xonsh = ">=0.12"' ""
+  '';
+
+  nativeBuildInputs = [
+    poetry-core
+  ];
+
+  propagatedBuildInputs = [
+    jupyter-client
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Xonsh jupyter kernel allows to run Xonsh shell code in Jupyter, JupyterLab, Euporia, etc.";
+    homepage = "https://github.com/xonsh/xontrib-jupyter";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
new file mode 100644
index 000000000000..d7e391354d02
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-vox/default.nix
@@ -0,0 +1,52 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  pytestCheckHook,
+  pytest-subprocess,
+  xonsh,
+  virtualenv,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-vox";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-vox";
+    rev = version;
+    hash = "sha256-OB1O5GZYkg7Ucaqak3MncnQWXhMD4BM4wXsYCDD0mhk=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5"' ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  disabledTests = [
+    "test_interpreter"
+  ];
+
+  propagatedInputs = [
+    virtualenv
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-subprocess
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Python virtual environment manager for the xonsh shell";
+    homepage = "https://github.com/xonsh/xontrib-vox";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}
diff --git a/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
new file mode 100644
index 000000000000..78f255415bb0
--- /dev/null
+++ b/pkgs/by-name/xo/xonsh/xontribs/xontrib-whole-word-jumping/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+
+  pytestCheckHook,
+  xonsh,
+}:
+
+buildPythonPackage rec {
+  pname = "xontrib-whole-word-jumping";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "xonsh";
+    repo = "xontrib-whole-word-jumping";
+    rev = version;
+    hash = "sha256-zLAOGW9prjYDQBDITFNMggn4X1JTyAnVdjkBOH9gXPs=";
+  };
+
+  prePatch = ''
+    substituteInPlace pyproject.toml \
+      --replace '"xonsh>=0.12.5", ' ""
+  '';
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    xonsh
+  ];
+
+  meta = with lib; {
+    description = "Additional keyboard navigation for interactive xonsh shells";
+    homepage = "https://github.com/xonsh/xontrib-whole-word-jumping";
+    license = licenses.mit;
+    maintainers = [ maintainers.greg ];
+  };
+}

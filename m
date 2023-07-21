From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.traceback-with-variables: init at 2.0.4
Date: Fri, 21 Jul 2023 23:01:12 +0000
Message-ID: <244733.patch.8f455f60bba3@nixpkgs.nixlore.dev>
In-Reply-To: <244733@nixpkgs.nixlore.dev>
References: <244733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244733/commits/8f455f60bba3b723a721c526496034b5fc2a2f3b
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../01-fix-test-ouput.patch                   | 52 +++++++++++++++++++
 .../traceback-with-variables/default.nix      | 47 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/traceback-with-variables/01-fix-test-ouput.patch
 create mode 100644 pkgs/development/python-modules/traceback-with-variables/default.nix

diff --git a/pkgs/development/python-modules/traceback-with-variables/01-fix-test-ouput.patch b/pkgs/development/python-modules/traceback-with-variables/01-fix-test-ouput.patch
new file mode 100644
index 000000000000..6e9830348b01
--- /dev/null
+++ b/pkgs/development/python-modules/traceback-with-variables/01-fix-test-ouput.patch
@@ -0,0 +1,52 @@
+diff --git a/tests/dumps/test_main.argparse_code_script_help.txt b/tests/dumps/test_main.argparse_code_script_help.txt
+index 83622e1..c0239c3 100644
+--- a/tests/dumps/test_main.argparse_code_script_help.txt
++++ b/tests/dumps/test_main.argparse_code_script_help.txt
+@@ -1,6 +1,6 @@
+ usage: code.py [-h]
+ --a A
+ 
+-optional arguments:
++options:
+   -h, --help  show this help message and exit
+   --a A
+diff --git a/tests/dumps/test_main.module.txt b/tests/dumps/test_main.module.txt
+index 59737d1..659b0ba 100644
+--- a/tests/dumps/test_main.module.txt
++++ b/tests/dumps/test_main.module.txt
+@@ -4,13 +4,14 @@ usage: server.py [-h]
+ [--directory DIRECTORY]
+ [port]
+ positional arguments:
+-  port                  Specify alternate port [default: 8000]
+-optional arguments:
++  port                  specify alternate port (default: 8000)
++
++options:
+   -h, --help            show this help message and exit
+-  --cgi                 Run as CGI Server
++  --cgi                 run as CGI server
+   --bind ADDRESS, -b ADDRESS
+-                        Specify alternate bind address [default: all
+-                        interfaces]
+---directory DIRECTORY, -d DIRECTORY
+-                        Specify alternative directory [default:current
+-                        directory]
++                        specify alternate bind address (default: all
++                        interfaces)
++  --directory DIRECTORY, -d DIRECTORY
++                        specify alternate directory (default: current
++                        directory)
+diff --git a/tests/dumps/test_main.simple_code_tool_help.txt b/tests/dumps/test_main.simple_code_tool_help.txt
+index 33a15dc..daecd9c 100644
+--- a/tests/dumps/test_main.simple_code_tool_help.txt
++++ b/tests/dumps/test_main.simple_code_tool_help.txt
+@@ -13,7 +13,7 @@ positional arguments:
+   script
+   script-arg
+ 
+-optional arguments:
++options:
+   -h, --help            show this help message and exit
+   --max-value-str-len MAX_VALUE_STR_LEN
+   --max-exc-str-len MAX_EXC_STR_LEN
diff --git a/pkgs/development/python-modules/traceback-with-variables/default.nix b/pkgs/development/python-modules/traceback-with-variables/default.nix
new file mode 100644
index 000000000000..26923a680b73
--- /dev/null
+++ b/pkgs/development/python-modules/traceback-with-variables/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pytestCheckHook
+, pytest-cov
+, ipython
+, pythonAtLeast
+}:
+
+buildPythonPackage rec {
+  pname = "traceback-with-variables";
+  version = "2.0.4";
+  format = "setuptools";
+  disabled = pythonAtLeast "3.11";
+
+  src = fetchFromGitHub {
+    owner = "andy-landy";
+    repo = "traceback_with_variables";
+    rev = "v${version}";
+    hash = "sha256-XxmWmGIwF+hd256XA8nWLxF5UTwZngL+0kQYfmsfYAA=";
+  };
+
+  patches = [
+    ./01-fix-test-ouput.patch
+  ];
+
+  pythonImportsCheck = [ "traceback_with_variables" ];
+
+  # warns about distutils removal in python 3.12
+  # would modify executable output and thereby fail tests
+  # can't use pytestFlagsArray as tests are a secondary command invokation
+  PYTHONWARNINGS = "ignore::DeprecationWarning";
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ipython
+  ];
+
+  meta = with lib; {
+    description = "Adds local variables to python traceback";
+    homepage = "https://github.com/andy-landy/traceback_with_variables";
+    changelog = "https://github.com/andy-landy/traceback_with_variables/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ blaggacao ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c2572b7a4e70..b142cba60744 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12820,6 +12820,8 @@ self: super: with self; {
 
   traceback2 = callPackage ../development/python-modules/traceback2 { };
 
+  traceback-with-variables = callPackage ../development/python-modules/traceback-with-variables { };
+
   tracerite = callPackage ../development/python-modules/tracerite { };
 
   tracing = callPackage ../development/python-modules/tracing { };

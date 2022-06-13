From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.qmake2cmake: init at unstable-2022-07-06
Date: Mon, 13 Jun 2022 14:53:41 +0000
Message-ID: <177530.patch.cbbc584a70a8@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530/commits/cbbc584a70a8a9d55ecdc9173aa46d3ee5dde17a
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qmake2cmake/default.nix    | 46 +++++++++++++++++++
 .../python-modules/qmake2cmake/readme.md      | 28 +++++++++++
 pkgs/top-level/python-packages.nix            |  4 +-
 3 files changed, 77 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/qmake2cmake/default.nix
 create mode 100644 pkgs/development/python-modules/qmake2cmake/readme.md

diff --git a/pkgs/development/python-modules/qmake2cmake/default.nix b/pkgs/development/python-modules/qmake2cmake/default.nix
new file mode 100644
index 000000000000..a0e75ac58d49
--- /dev/null
+++ b/pkgs/development/python-modules/qmake2cmake/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchPypi
+, fetchFromGitHub
+, buildPythonPackage
+, packaging
+, portalocker
+, sympy
+, networkx
+, xdg
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "qmake2cmake";
+  version = "unstable-2022-07-06";
+
+  src = fetchFromGitHub {
+    # https://github.com/milahu/qmake2cmake/tree/fix-for-pyqt-builder
+    # upstream issue https://bugreports.qt.io/browse/QTBUG-104194
+    owner = "milahu";
+    repo = "qmake2cmake";
+    rev = "118ee3bde43aaf0e1f00d9460c52358a88ad4c99";
+    sha256 = "XQIQxf9diX5zLOt19pwgowcxhvXA/MQJSGUQE/DgliY=";
+  };
+
+  propagatedBuildInputs = [
+    packaging
+    portalocker
+    sympy
+    networkx
+    xdg
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "qmake2cmake" ];
+
+    meta = with lib; {
+      description = "Tool to convert qmake .pro files to CMakeLists.txt	";
+      homepage = "https://code.qt.io/cgit/qt/qmake2cmake.git/";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ milahu ];
+    };
+}
diff --git a/pkgs/development/python-modules/qmake2cmake/readme.md b/pkgs/development/python-modules/qmake2cmake/readme.md
new file mode 100644
index 000000000000..64e8c6910ee7
--- /dev/null
+++ b/pkgs/development/python-modules/qmake2cmake/readme.md
@@ -0,0 +1,28 @@
+# qmake2cmake
+
+convert qmake projects to cmake
+
+## usage
+
+see examples in
+
+* pkgs/development/python-modules/pyqt/6.nix
+* pkgs/development/python-modules/pyqtwebengine/6.nix
+
+## debugging
+
+```nix
+stdenv.mkDerivation {
+  # debug cmake
+  cmakeFlags = [ "--debug-output" ];
+  # debug make
+  makeFlags = [ "-d" ];
+  QMAKE2CMAKE_DEBUG = "1";
+  SIP_DEBUG = "1";
+  PYQT_BUILDER_DEBUG = "1";
+  # debug qmake2cmake: dump generated files to stdout (to the build log)
+  QMAKE2CMAKE_DEBUG_DUMP_FILES = "1"; # dump *.pro and CMakeLists.txt files
+  #PYQT_BUILDER_DEBUG_DUMP_MAKE_FILES = "1"; # dump Makefile files
+  #SIP_DEBUG_DUMP_FILES = "1"; # dump *.cpp and *.h files
+}
+```
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93cf960d6f0e..df9cce4bdbe0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9036,7 +9036,9 @@ in {
 
   qiskit-terra = callPackage ../development/python-modules/qiskit-terra { };
 
-  qnap-qsw = callPackage ../development/python-modules/qnap-qsw{ };
+  qmake2cmake = callPackage ../development/python-modules/qmake2cmake { };
+
+  qnap-qsw = callPackage ../development/python-modules/qnap-qsw { };
 
   qnapstats = callPackage ../development/python-modules/qnapstats { };
 

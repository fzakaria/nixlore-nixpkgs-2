From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.nutils: init at 7.0
Date: Fri, 22 Apr 2022 07:08:30 +0000
Message-ID: <169716.patch.fae5f5aa902f@nixpkgs.nixlore.dev>
In-Reply-To: <169716@nixpkgs.nixlore.dev>
References: <169716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169716/commits/fae5f5aa902fe32d56cb7b59b25d9947f0b1f95f
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nutils/default.nix         | 32 +++++++++++++++++++
 .../python-modules/stringly/default.nix       | 10 ++++--
 .../python-modules/treelog/default.nix        | 10 ++++--
 pkgs/top-level/python-packages.nix            |  2 ++
 4 files changed, 48 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/nutils/default.nix

diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
new file mode 100644
index 000000000000..884869107963
--- /dev/null
+++ b/pkgs/development/python-modules/nutils/default.nix
@@ -0,0 +1,32 @@
+{ lib, python, buildPythonPackage, fetchPypi, numpy, treelog, stringly, coverage }:
+
+buildPythonPackage rec {
+  pname = "nutils";
+  version = "7.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1sw310l2yb8wbcv2qhik8s928zjh2syzz2qxisglbzski9qdw2x6";
+  };
+
+  pythonImportChecks = [ "nutils" ];
+
+  propagatedBuildInputs = [
+    numpy
+    treelog
+    stringly
+  ];
+
+  checkInputs = [ coverage ];
+
+  checkPhase = ''
+    ${python.interpreter} -m unittest
+  '';
+
+  meta = with lib; {
+    description = "Numerical Utilities for Finite Element Analysis";
+    homepage = "https://www.nutils.org/";
+    license = licenses.mit;
+    maintainers = [ maintainers.Scriptkiddi ];
+  };
+}
diff --git a/pkgs/development/python-modules/stringly/default.nix b/pkgs/development/python-modules/stringly/default.nix
index 90e36426d0bb..777fc11ed37f 100644
--- a/pkgs/development/python-modules/stringly/default.nix
+++ b/pkgs/development/python-modules/stringly/default.nix
@@ -1,4 +1,4 @@
-{ lib , buildPythonPackage , fetchPypi, typing-extensions }:
+{ lib , python, buildPythonPackage , fetchPypi, typing-extensions }:
 
 buildPythonPackage rec {
   pname = "stringly";
@@ -6,7 +6,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256:09fi9dgf27v4qi0mwwms7hpwim9qpyalckd66p7nlmfp6c8bzppq";
+    sha256 = "09fi9dgf27v4qi0mwwms7hpwim9qpyalckd66p7nlmfp6c8bzppq";
   };
 
   pythonImportsCheck = [ "stringly" ];
@@ -15,10 +15,14 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  checkPhase = ''
+    ${python.interpreter} -m unittest
+  '';
+
   meta = with lib; {
     description = "Stringly: Human Readable Object Serialization";
     homepage = "https://github.com/evalf/stringly";
     license = licenses.mit;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
+    maintainers = [ maintainers.Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
index 5edf1502cb35..e3b85cd64fb8 100644
--- a/pkgs/development/python-modules/treelog/default.nix
+++ b/pkgs/development/python-modules/treelog/default.nix
@@ -1,4 +1,4 @@
-{ lib , buildPythonPackage , fetchPypi, typing-extensions }:
+{ lib , python, buildPythonPackage , fetchPypi, typing-extensions }:
 
 buildPythonPackage rec {
   pname = "treelog";
@@ -6,7 +6,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256:0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";
+    sha256 = "0hnivz4p4llky6djxgcsr9r3j4vr46mkjvp0ksybhpx0fsnhdi81";
   };
 
   pythonImportsCheck = [ "treelog" ];
@@ -15,10 +15,14 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  checkPhase = ''
+    ${python.interpreter} -m unittest
+  '';
+
   meta = with lib; {
     description = "Logging framework that organizes messages in a tree structure";
     homepage = "https://github.com/evalf/treelog";
     license = licenses.mit;
-    maintainers = [ lib.maintainers.Scriptkiddi ];
+    maintainers = [ maintainers.Scriptkiddi ];
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 344c761023a9..2f7579a333dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5736,6 +5736,8 @@ in {
 
   nunavut = callPackage ../development/python-modules/nunavut { };
 
+  nutils = callPackage ../development/python-modules/nutils { };
+
   nvchecker = callPackage ../development/python-modules/nvchecker { };
 
   python-nvd3 = callPackage ../development/python-modules/python-nvd3 { };

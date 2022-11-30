From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Attempt to get lineedit, rchitect, radian tests running
Date: Wed, 30 Nov 2022 08:36:19 +0000
Message-ID: <203725.patch.2575865114a2@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/2575865114a28ec77562fd731bf917e1f4074dfe
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lineedit/default.nix       | 14 +++++---
 .../python-modules/radian/default.nix         | 35 ++++++++++++++-----
 .../python-modules/rchitect/default.nix       | 23 +++++++-----
 3 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
index dec54dda2f4a..6d527fe5acce 100644
--- a/pkgs/development/python-modules/lineedit/default.nix
+++ b/pkgs/development/python-modules/lineedit/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , pygments
 , six
 , wcwidth
@@ -10,12 +10,16 @@ buildPythonPackage rec {
   pname = "lineedit";
   version = "0.1.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "9HlUeRVONQrZz26L5q06ePEPiSuZZ1ry+BQPLYR/bz8=";
+  src = fetchFromGitHub {
+    owner = "randy3k";
+    repo = pname;
+    rev = "4262e9852aa50b09ff3f0569e1840b003ed00584";
+    sha256 = "fq2NpjIQkIq1yzXEUxi6cz80kutVqcH6MqJXHtpTFsk=";
   };
 
-  # Tests not included in PyPI release
+  # Tests fail with "[Errno 1] Operation not permitted". This is
+  # preceded by "Warning: Input is not to a terminal (fd=0)", so
+  # probably related.
   doCheck = false;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index 29465b132c06..a072d4ec32a3 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -1,9 +1,14 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
+, coverage
 , lineedit
+, pexpect
+, ptyprocess
 , pygments
-, pytest-runner
+, pyte
+, pytestCheckHook
+, R
 , rchitect
 , six
 }:
@@ -12,16 +17,30 @@ buildPythonPackage rec {
   pname = "radian";
   version = "0.5.11";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "hM2IDcBjOFIRC3SdNO9PSM8TqI1ga1GvCFQkqf4Tyto=";
+  src = fetchFromGitHub {
+    owner = "randy3k";
+    repo = pname;
+    rev = "c1579e6b3fa1c302961d08debe17232127616b9b";
+    sha256 = "SAVZgdLv7DZNwfvbu98m3cSZuv/XrRRZXHTT+58z8Ao=";
   };
 
-  buildInputs = [
-    pytest-runner
+  postPatch = ''
+    substituteInPlace setup.py --replace '"pytest-runner"' ""
+  '';
+
+  checkInputs = [
+    pytestCheckHook
+    coverage
+    pyte
+    pexpect
+    ptyprocess
+  ];
+
+  nativeBuildInputs = [
+    R # needed at setup time to detect R_HOME
   ];
 
-  # Tests not included in PyPI release
+  # Tests fail in mysterious ways with empty exception values
   doCheck = false;
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index 04263b79de2b..aa86d5d20aa5 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -1,8 +1,8 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , cffi
-, pytest-runner
+, pytestCheckHook
 , six
 }:
 
@@ -10,16 +10,23 @@ buildPythonPackage rec {
   pname = "rchitect";
   version = "0.3.32";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "ghA7Go1E3TcGqgvY6CVP5UKN1S1GLwy5hmxYPrcoasM=";
+  src = fetchFromGitHub {
+    owner = "randy3k";
+    repo = pname;
+    rev = "0f3d5a191cca895a1cb9c41f8391520a08e8b9fc";
+    sha256 = "B+laYoW1XEq+XOoD/gjDngy8o9OSFJPpqdXVpvDIjLA=";
   };
 
-  buildInputs = [
-    pytest-runner
+  postPatch = ''
+    substituteInPlace setup.py --replace '"pytest-runner"' ""
+  '';
+
+  checkInputs = [
+    pytestCheckHook
   ];
 
-  # Tests not included in PyPI release
+  # Problems importing rchitect._cffi, which is a module built with
+  # cffi
   doCheck = false;
 
   propagatedBuildInputs = [

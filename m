From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] radian: init at 0.5.11 and provide radianWrapper
Date: Wed, 30 Nov 2022 08:36:16 +0000
Message-ID: <203725.patch.3a0b94528951@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/3a0b94528951424881514610f4d79db569ea2b90
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:
lineedit: init at 0.1.6
rchitect: init at 0.3.32
---
 .../python-modules/lineedit/default.nix       | 33 +++++++++++++++
 .../python-modules/radian/default.nix         | 40 +++++++++++++++++++
 .../python-modules/rchitect/default.nix       | 40 +++++++++++++++++++
 pkgs/development/r-modules/wrapper-radian.nix | 15 +++++++
 pkgs/top-level/all-packages.nix               | 10 +++++
 pkgs/top-level/python-packages.nix            |  6 +++
 6 files changed, 144 insertions(+)
 create mode 100644 pkgs/development/python-modules/lineedit/default.nix
 create mode 100644 pkgs/development/python-modules/radian/default.nix
 create mode 100644 pkgs/development/python-modules/rchitect/default.nix
 create mode 100644 pkgs/development/r-modules/wrapper-radian.nix

diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
new file mode 100644
index 000000000000..70b2fd1c97f4
--- /dev/null
+++ b/pkgs/development/python-modules/lineedit/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, pygments
+, six
+, wcwidth
+}:
+
+buildPythonPackage rec {
+  pname = "lineedit";
+  version = "0.1.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "9HlUeRVONQrZz26L5q06ePEPiSuZZ1ry+BQPLYR/bz8=";
+  };
+
+  # Tests not included in PyPI release
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    pygments
+    six
+    wcwidth
+  ];
+
+  meta = with lib; {
+    description = "A readline library based on prompt_toolkit which supports multiple modes.";
+    homepage = "https://github.com/randy3k/lineedit";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jdreaver ];
+  };
+}
diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
new file mode 100644
index 000000000000..855e91e8c24a
--- /dev/null
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, lineedit
+, pygments
+, pytest-runner
+, rchitect
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "radian";
+  version = "0.5.11";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "hM2IDcBjOFIRC3SdNO9PSM8TqI1ga1GvCFQkqf4Tyto=";
+  };
+
+  buildInputs = [
+    pytest-runner
+  ];
+
+  # Tests not included in PyPI release
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    lineedit
+    pygments
+    rchitect
+    six
+  ];
+
+  meta = with lib; {
+    description = "A 21 century R console.";
+    homepage = "https://github.com/randy3k/radian";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jdreaver ];
+  };
+}
diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
new file mode 100644
index 000000000000..d370a1718e3e
--- /dev/null
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, isPy27
+, backports-shutil-which
+, cffi
+, pytest-runner
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "rchitect";
+  version = "0.3.32";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "ghA7Go1E3TcGqgvY6CVP5UKN1S1GLwy5hmxYPrcoasM=";
+  };
+
+  buildInputs = [
+    pytest-runner
+  ];
+
+  # Tests not included in PyPI release
+  doCheck = false;
+
+  propagatedBuildInputs = [
+    cffi
+    six
+  ] ++ lib.optionals isPy27 [
+    backports-shutil-which
+  ];
+
+  meta = with lib; {
+    description = "Interoperate R with Python";
+    homepage = "https://github.com/randy3k/rchitect";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jdreaver ];
+  };
+}
diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
new file mode 100644
index 000000000000..53324f2ffeec
--- /dev/null
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -0,0 +1,15 @@
+{ lib, runCommand, R, recommendedPackages, packages, makeWrapper, radian }:
+
+runCommand "radian-wrapper" {
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  nativeBuildInputs = [makeWrapper];
+
+  buildInputs = [R] ++ recommendedPackages ++ packages;
+}
+''
+makeWrapper ${radian}/bin/radian $out/bin/radian \
+  --set R_LIBS_SITE "$R_LIBS_SITE" \
+  --set R_HOME ${R}/lib/R
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2c44c764967..2374ee6342a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23423,6 +23423,16 @@ with pkgs;
     packages = [];
   };
 
+  radianWrapper = callPackage ../development/r-modules/wrapper-radian.nix {
+    recommendedPackages = with rPackages; [
+      boot class cluster codetools foreign KernSmooth lattice MASS
+      Matrix mgcv nlme nnet rpart spatial survival
+    ];
+    # Override this attribute to register additional libraries.
+    packages = [];
+    radian = python3Packages.radian;
+  };
+
   rstudioWrapper = libsForQt5.callPackage ../development/r-modules/wrapper-rstudio.nix {
     recommendedPackages = with rPackages; [
       boot class cluster codetools foreign KernSmooth lattice MASS
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5136e0a8a103..1a62adf20e0e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5327,6 +5327,8 @@ self: super: with self; {
 
   linecache2 = callPackage ../development/python-modules/linecache2 { };
 
+  lineedit = callPackage ../development/python-modules/lineedit { };
+
   line_profiler = callPackage ../development/python-modules/line_profiler { };
 
   lingua = callPackage ../development/python-modules/lingua { };
@@ -9568,6 +9570,8 @@ self: super: with self; {
     radicale = pkgs.radicale.override { python3 = python; };
   };
 
+  radian = callPackage ../development/python-modules/radian { };
+
   radio_beam = callPackage ../development/python-modules/radio_beam { };
 
   radios = callPackage ../development/python-modules/radios { };
@@ -9612,6 +9616,8 @@ self: super: with self; {
 
   rbtools = callPackage ../development/python-modules/rbtools { };
 
+  rchitect = callPackage ../development/python-modules/rchitect { };
+
   rcssmin = callPackage ../development/python-modules/rcssmin { };
 
   rdflib = callPackage ../development/python-modules/rdflib { };

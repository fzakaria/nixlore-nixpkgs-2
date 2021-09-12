From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 18:22:18 +0000
Message-ID: <137555.patch.8dab5ab5bdda@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555/commits/8dab5ab5bdda4a36b2edeaf26d2c04df3c392624
X-GitHub-Login: jdreaver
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
index 748f70eefeef..4579bbaedb3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19748,6 +19748,16 @@ with pkgs;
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
index d0dd5eb8a1de..5171e13d9b6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4251,6 +4251,8 @@ in {
 
   linecache2 = callPackage ../development/python-modules/linecache2 { };
 
+  lineedit = callPackage ../development/python-modules/lineedit { };
+
   line_profiler = callPackage ../development/python-modules/line_profiler { };
 
   linkify-it-py = callPackage ../development/python-modules/linkify-it-py { };
@@ -7633,6 +7635,8 @@ in {
 
   rachiopy = callPackage ../development/python-modules/rachiopy { };
 
+  radian = callPackage ../development/python-modules/radian { };
+
   radicale_infcloud = callPackage ../development/python-modules/radicale_infcloud { };
 
   radio_beam = callPackage ../development/python-modules/radio_beam { };
@@ -7669,6 +7673,8 @@ in {
 
   rbtools = callPackage ../development/python-modules/rbtools { };
 
+  rchitect = callPackage ../development/python-modules/rchitect { };
+
   rcssmin = callPackage ../development/python-modules/rcssmin { };
 
   rdflib = callPackage ../development/python-modules/rdflib { };

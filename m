From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libroadrunner: init at 2.2.0
Date: Thu, 07 Apr 2022 12:38:40 +0000
Message-ID: <167701.patch.5844929ea309@nixpkgs.nixlore.dev>
In-Reply-To: <167701@nixpkgs.nixlore.dev>
References: <167701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167701/commits/5844929ea3095ce697f1214bbb9b7d980ffb8e86
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Change-numpy-version.patch           | 20 ++++++
 .../libraries/libroadrunner/default.nix       | 64 +++++++++++++++++++
 .../libroadrunner/roadrunner-deps.nix         | 33 ++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch
 create mode 100644 pkgs/development/libraries/libroadrunner/default.nix
 create mode 100644 pkgs/development/libraries/libroadrunner/roadrunner-deps.nix

diff --git a/pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch b/pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch
new file mode 100644
index 000000000000..33e43ed43f09
--- /dev/null
+++ b/pkgs/development/libraries/libroadrunner/0001-Change-numpy-version.patch
@@ -0,0 +1,20 @@
+From 12ba5c8820d95c562b15e10cc39e1ba8037f0086 Mon Sep 17 00:00:00 2001
+From: Scriptkiddi <fritz@otlinghaus.it>
+Date: Thu, 3 Mar 2022 08:38:49 +0100
+Subject: [PATCH] Change numpy version
+
+---
+ requirements.txt | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/requirements.txt b/requirements.txt
+index d1ed32c45..835ae56ed 100644
+--- a/requirements.txt
++++ b/requirements.txt
+@@ -1,2 +1 @@
+-numpy>=1.22.0;python_version>"3.7"
+-numpy>=1.21.0;python_version<="3.7"
++numpy>=1.21.0;python_version<="3.9"
+-- 
+2.33.1
+
diff --git a/pkgs/development/libraries/libroadrunner/default.nix b/pkgs/development/libraries/libroadrunner/default.nix
new file mode 100644
index 000000000000..267a2d47ceca
--- /dev/null
+++ b/pkgs/development/libraries/libroadrunner/default.nix
@@ -0,0 +1,64 @@
+{ lib, stdenv, callPackage, fetchFromGitHub, cmake, gcc, boost, eigen, libxml2, mpi, python3, petsc, llvm_13, swig4 }:
+
+let
+  pythonDeps = with python3.pkgs; [
+    numpy
+    matplotlib
+  ];
+
+  roadrunner-deps = callPackage ./roadrunner-deps.nix { };
+
+  version = "2.2.0";
+
+  roadrunner = stdenv.mkDerivation rec {
+    inherit version;
+    pname = "roadrunner";
+
+    src = fetchFromGitHub {
+      owner = "sys-bio";
+      repo = pname;
+      rev = "v${version}";
+      sha256 = "0y7r0f1fm6xw57yf9wximw7vll1bpr7fsx477kraabskvqyfpg7r";
+    };
+
+    buildPhase = ''
+      substituteInPlace requirements.txt --replace 'numpy>=1.21.0;python_version<="3.7"' 'numpy>=1.21.0;python_version<="3.9"'
+      export LD_LIBRARY_PATH=$PWD/lib
+    '';
+
+    cmakeFlags = [
+      "-DCMAKE_BUILD_TYPE=Release"
+      "-DBUILD_RR_PLUGINS=ON"
+      "-DRR_DEPENDENCIES_INSTALL_PREFIX=${roadrunner-deps}"
+      "-DLLVM_INSTALL_PREFIX=${llvm_13}"
+      "-DBUILD_TESTS=ON"
+      "-DBUILD_PYTHON=ON"
+      "-DSWIG_EXECUTABLE=${swig4}/bin/swig"
+      "-DPython_ROOT_DIR=${python3}"
+      "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
+    ];
+
+
+    nativeBuildInputs = [ cmake ] ++ pythonDeps;
+    buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy roadrunner-deps llvm_13 swig4 ];
+
+    meta = {
+      description = "A high performance and portable simulation engine for systems and synthetic biology.";
+      license = with lib.licenses; [ asl20 ];
+      homepage = "https://libroadrunner.org/";
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ Scriptkiddi ];
+    };
+  };
+
+
+  roadrunner-python = python3.pkgs.buildPythonPackage rec {
+    pname = "roadrunner-python";
+    inherit version;
+    src = "${roadrunner.out}";
+    pythonImportsCheck = [ "roadrunner" ];
+
+    propagatedBuildInputs = pythonDeps;
+  };
+in roadrunner // { passthru.python = roadrunner-python; }
+
diff --git a/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix b/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix
new file mode 100644
index 000000000000..e8244161e340
--- /dev/null
+++ b/pkgs/development/libraries/libroadrunner/roadrunner-deps.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, cmake, gcc, boost, eigen, libxml2, mpi, python3, petsc }:
+
+stdenv.mkDerivation rec {
+  pname = "libroadrunner-deps";
+  version = "2.0.7";
+
+  src = fetchFromGitHub {
+    owner = "sys-bio";
+    repo = pname;
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256:07lmrljpv5ycygwpdvg22ad6l78brvqzpgjrsfljxfjqnzbxlvpl";
+  };
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+  ];
+
+  hardeningDisable = [ "format" ];
+
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ boost eigen libxml2 mpi python3 python3.pkgs.numpy ];
+
+  meta = {
+    description = "preCICE stands for Precise Code Interaction Coupling Environment";
+    license = with lib.licenses; [ gpl3 ];
+    homepage = "https://www.precice.org/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5677de306b10..4ded4d3e839f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18732,6 +18732,8 @@ with pkgs;
 
   libqt5pas = libsForQt5.callPackage ../development/compilers/fpc/libqt5pas.nix { };
 
+  libroadrunner = callPackage ../development/libraries/libroadrunner { };
+
   libroxml = callPackage ../development/libraries/libroxml { };
 
   librsvg = callPackage ../development/libraries/librsvg {

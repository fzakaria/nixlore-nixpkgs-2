From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fenics: use normal pytest
Date: Mon, 25 Apr 2022 14:48:23 +0000
Message-ID: <170266.patch.af7d06ed59d9@nixpkgs.nixlore.dev>
In-Reply-To: <170266@nixpkgs.nixlore.dev>
References: <170266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170266/commits/af7d06ed59d9caa1bb03de7c6624d93b2c084cdf
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/fenics/default.nix | 272 ------------------
 .../python-modules/fenics/default.nix         | 264 +++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +-
 3 files changed, 265 insertions(+), 273 deletions(-)
 delete mode 100644 pkgs/development/libraries/science/math/fenics/default.nix
 create mode 100644 pkgs/development/python-modules/fenics/default.nix

diff --git a/pkgs/development/libraries/science/math/fenics/default.nix b/pkgs/development/libraries/science/math/fenics/default.nix
deleted file mode 100644
index 9ca4d6314c1e..000000000000
--- a/pkgs/development/libraries/science/math/fenics/default.nix
+++ /dev/null
@@ -1,272 +0,0 @@
-{ lib, stdenv
-, fetchurl
-, fetchpatch
-, boost
-, cmake
-, doxygen
-, eigen
-, mpi4py
-, numpy
-, pkg-config
-, pybind11
-, pytest
-, pythonPackages
-, six
-, sympy
-, gtest
-, hdf5
-, mpi
-, ply
-, python
-, scotch
-, setuptools
-, sphinx
-, suitesparse
-, swig
-, zlib
-, blas
-, lapack
-, nixosTests
-}:
-let
-  version = "2019.1.0";
-
-  # TODO: test with newer pytest
-  pytest = pythonPackages.callPackage
-    ../../../../python2-modules/pytest {
-      # hypothesis tests require pytest that causes dependency cycle
-      hypothesis = pythonPackages.hypothesis.override {
-        doCheck = false;
-      };
-    };
-
-  dijitso = pythonPackages.buildPythonPackage {
-    pname = "dijitso";
-    inherit version;
-    src = fetchurl {
-      url = "https://bitbucket.org/fenics-project/dijitso/downloads/dijitso-${version}.tar.gz";
-      sha256 = "1ncgbr0bn5cvv16f13g722a0ipw6p9y6p4iasxjziwsp8kn5x97a";
-    };
-    propagatedBuildInputs = [ numpy six ];
-    checkInputs = [ pytest ];
-    preCheck = ''
-      export HOME=$PWD
-    '';
-    checkPhase = ''
-      runHook preCheck
-      py.test test/
-      runHook postCheck
-    '';
-    meta = {
-      description = "Distributed just-in-time shared library building";
-      homepage = "https://fenicsproject.org/";
-      platforms = lib.platforms.all;
-      license = lib.licenses.lgpl3;
-    };
-  };
-
-  fiat = pythonPackages.buildPythonPackage {
-    pname = "fiat";
-    inherit version;
-    src = fetchurl {
-      url = "https://bitbucket.org/fenics-project/fiat/downloads/fiat-${version}.tar.gz";
-      sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
-    };
-    propagatedBuildInputs = [ numpy six sympy ];
-    checkInputs = [ pytest ];
-
-    preCheck = ''
-      # Workaround pytest 4.6.3 issue.
-      # See: https://bitbucket.org/fenics-project/fiat/pull-requests/59
-      rm test/unit/test_quadrature.py
-      rm test/unit/test_reference_element.py
-      rm test/unit/test_fiat.py
-    '';
-    checkPhase = ''
-      runHook preCheck
-      py.test test/unit/
-      runHook postCheck
-    '';
-    meta = {
-      description = "Automatic generation of finite element basis functions";
-      homepage = "https://fenicsproject.org/";
-      platforms = lib.platforms.all;
-      license = lib.licenses.lgpl3;
-    };
-  };
-
-  ufl = pythonPackages.buildPythonPackage {
-    pname = "ufl";
-    inherit version;
-    src = fetchurl {
-      url = "https://bitbucket.org/fenics-project/ufl/downloads/ufl-${version}.tar.gz";
-      sha256 = "04daxwg4y9c51sdgvwgmlc82nn0fjw7i2vzs15ckdc7dlazmcfi1";
-    };
-    propagatedBuildInputs = [ numpy six ];
-    checkInputs = [ pytest ];
-    checkPhase = ''
-      runHook preCheck
-      py.test test/
-      runHook postCheck
-    '';
-    meta = {
-      description = "A domain-specific language for finite element variational forms";
-      homepage = "https://fenicsproject.org/";
-      platforms = lib.platforms.all;
-      license = lib.licenses.lgpl3;
-    };
-  };
-
-  ffc = pythonPackages.buildPythonPackage {
-    pname = "ffc";
-    inherit version;
-    src = fetchurl {
-      url = "https://bitbucket.org/fenics-project/ffc/downloads/ffc-${version}.tar.gz";
-      sha256 = "1zdg6pziss4va74pd7jjl8sc3ya2gmhpypccmyd8p7c66ji23y2g";
-    };
-    nativeBuildInputs = [
-      pybind11
-    ];
-    propagatedBuildInputs = [
-      dijitso
-      fiat
-      numpy
-      six
-      sympy
-      ufl
-      setuptools
-    ];
-    checkInputs = [ pytest ];
-    preCheck = ''
-      export HOME=$PWD
-      rm test/unit/ufc/finite_element/test_evaluate.py
-    '';
-    checkPhase = ''
-      runHook preCheck
-      py.test test/unit/
-      runHook postCheck
-    '';
-    meta = {
-      description = "A compiler for finite element variational forms";
-      homepage = "https://fenicsproject.org/";
-      platforms = lib.platforms.all;
-      license = lib.licenses.lgpl3;
-    };
-  };
-  dolfin = stdenv.mkDerivation {
-    pname = "dolfin";
-    inherit version;
-    src = fetchurl {
-      url = "https://bitbucket.org/fenics-project/dolfin/downloads/dolfin-${version}.tar.gz";
-      sha256 = "0kbyi4x5f6j4zpasch0swh0ch81w2h92rqm1nfp3ydi4a93vky33";
-    };
-    patches = [
-      (fetchpatch {
-        name = "fix-double-prefix.patch";
-        url = "https://bitbucket.org/josef_kemetmueller/dolfin/commits/328e94acd426ebaf2243c072b806be3379fd4340/raw";
-        sha256 = "1zj7k3y7vsx0hz3gwwlxhq6gdqamqpcw90d4ishwx5ps5ckcsb9r";
-      })
-    ];
-    propagatedBuildInputs = [
-      dijitso
-      fiat
-      numpy
-      six
-      ufl
-    ];
-    nativeBuildInputs = [
-      cmake
-      doxygen
-      pkg-config
-    ];
-    buildInputs = [
-      boost
-      dijitso
-      eigen
-      ffc
-      fiat
-      hdf5
-      mpi
-      numpy
-      blas
-      lapack
-      ply
-      python
-      scotch
-      six
-      sphinx
-      suitesparse
-      swig
-      sympy
-      ufl
-      zlib
-    ];
-    cmakeFlags = [
-      "-DDOLFIN_CXX_FLAGS=-std=c++11"
-      "-DDOLFIN_AUTO_DETECT_MPI=ON"
-      "-DDOLFIN_ENABLE_CHOLMOD=ON"
-      "-DDOLFIN_ENABLE_DOCS=ON"
-      "-DDOLFIN_ENABLE_HDF5=ON"
-      "-DDOLFIN_ENABLE_MPI=ON"
-      "-DDOLFIN_ENABLE_SCOTCH=ON"
-      "-DDOLFIN_ENABLE_UMFPACK=ON"
-      "-DDOLFIN_ENABLE_ZLIB=ON"
-      "-DDOLFIN_SKIP_BUILD_TESTS=ON" # Otherwise SCOTCH is not found
-      # TODO: Enable the following features
-      "-DDOLFIN_ENABLE_PARMETIS=OFF"
-      "-DDOLFIN_ENABLE_PETSC=OFF"
-      "-DDOLFIN_ENABLE_SLEPC=OFF"
-      "-DDOLFIN_ENABLE_TRILINOS=OFF"
-    ];
-    installCheckPhase = ''
-      source $out/share/dolfin/dolfin.conf
-      make runtests
-    '';
-    meta = {
-      description = "The FEniCS Problem Solving Environment in Python and C++";
-      homepage = "https://fenicsproject.org/";
-      license = lib.licenses.lgpl3;
-    };
-  };
-  python-dolfin = pythonPackages.buildPythonPackage rec {
-    pname = "dolfin";
-    inherit version;
-    disabled = pythonPackages.isPy27;
-    src = dolfin.src;
-    sourceRoot = "${pname}-${version}/python";
-    nativeBuildInputs = [
-      pybind11
-      cmake
-    ];
-    dontUseCmakeConfigure = true;
-    preConfigure = ''
-      export CMAKE_PREFIX_PATH=${pybind11}/share/cmake/pybind11:$CMAKE_PREFIX_PATH
-      substituteInPlace setup.py --replace "pybind11==2.2.4" "pybind11"
-      substituteInPlace dolfin/jit/jit.py \
-        --replace 'pkgconfig.exists("dolfin")' 'pkgconfig.exists("${dolfin}/lib/pkgconfig/dolfin.pc")' \
-        --replace 'pkgconfig.parse("dolfin")' 'pkgconfig.parse("${dolfin}/lib/pkgconfig/dolfin.pc")'
-    '';
-    buildInputs = [
-      dolfin
-      boost
-    ];
-
-    propagatedBuildInputs = [
-      dijitso
-      ffc
-      mpi4py
-      numpy
-      ufl
-      pythonPackages.pkgconfig
-      pythonPackages.pybind11
-    ];
-    doCheck = false; # Tries to orte_ess_init and call ssh to localhost
-    passthru.tests = { inherit (nixosTests) fenics; };
-    meta = {
-      description = "Python bindings for the DOLFIN FEM compiler";
-      homepage = "https://fenicsproject.org/";
-      platforms = lib.platforms.all;
-      license = lib.licenses.lgpl3;
-    };
-  };
-in python-dolfin
diff --git a/pkgs/development/python-modules/fenics/default.nix b/pkgs/development/python-modules/fenics/default.nix
new file mode 100644
index 000000000000..f1ccc5efc84b
--- /dev/null
+++ b/pkgs/development/python-modules/fenics/default.nix
@@ -0,0 +1,264 @@
+{ lib, stdenv
+, fetchurl
+, fetchpatch
+, blas
+, boost
+, cmake
+, doxygen
+, eigen
+, gtest
+, hdf5
+, lapack
+, mpi
+, mpi4py
+, numpy
+, pkg-config
+, ply
+, pybind11
+, pytest
+, python
+, pythonPackages
+, scotch
+, setuptools
+, six
+, sphinx
+, suitesparse
+, swig
+, sympy
+, zlib
+, nixosTests
+}:
+
+let
+  version = "2019.1.0";
+
+  dijitso = pythonPackages.buildPythonPackage {
+    pname = "dijitso";
+    inherit version;
+    src = fetchurl {
+      url = "https://bitbucket.org/fenics-project/dijitso/downloads/dijitso-${version}.tar.gz";
+      sha256 = "1ncgbr0bn5cvv16f13g722a0ipw6p9y6p4iasxjziwsp8kn5x97a";
+    };
+    propagatedBuildInputs = [ numpy six ];
+    checkInputs = [ pytest ];
+    preCheck = ''
+      export HOME=$PWD
+    '';
+    checkPhase = ''
+      runHook preCheck
+      py.test test/
+      runHook postCheck
+    '';
+    meta = {
+      description = "Distributed just-in-time shared library building";
+      homepage = "https://fenicsproject.org/";
+      platforms = lib.platforms.all;
+      license = lib.licenses.lgpl3;
+    };
+  };
+
+  fiat = pythonPackages.buildPythonPackage {
+    pname = "fiat";
+    inherit version;
+    src = fetchurl {
+      url = "https://bitbucket.org/fenics-project/fiat/downloads/fiat-${version}.tar.gz";
+      sha256 = "1sbi0fbr7w9g9ajr565g3njxrc3qydqjy3334vmz5xg0rd3106il";
+    };
+    propagatedBuildInputs = [ numpy six sympy ];
+    checkInputs = [ pytest ];
+
+    preCheck = ''
+      # Workaround pytest 4.6.3 issue.
+      # See: https://bitbucket.org/fenics-project/fiat/pull-requests/59
+      rm test/unit/test_quadrature.py
+      rm test/unit/test_reference_element.py
+      rm test/unit/test_fiat.py
+    '';
+    checkPhase = ''
+      runHook preCheck
+      py.test test/unit/
+      runHook postCheck
+    '';
+    meta = {
+      description = "Automatic generation of finite element basis functions";
+      homepage = "https://fenicsproject.org/";
+      platforms = lib.platforms.all;
+      license = lib.licenses.lgpl3;
+    };
+  };
+
+  ufl = pythonPackages.buildPythonPackage {
+    pname = "ufl";
+    inherit version;
+    src = fetchurl {
+      url = "https://bitbucket.org/fenics-project/ufl/downloads/ufl-${version}.tar.gz";
+      sha256 = "04daxwg4y9c51sdgvwgmlc82nn0fjw7i2vzs15ckdc7dlazmcfi1";
+    };
+    propagatedBuildInputs = [ numpy six ];
+    checkInputs = [ pytest ];
+    checkPhase = ''
+      runHook preCheck
+      py.test test/
+      runHook postCheck
+    '';
+    meta = {
+      description = "A domain-specific language for finite element variational forms";
+      homepage = "https://fenicsproject.org/";
+      platforms = lib.platforms.all;
+      license = lib.licenses.lgpl3;
+    };
+  };
+
+  ffc = pythonPackages.buildPythonPackage {
+    pname = "ffc";
+    inherit version;
+    src = fetchurl {
+      url = "https://bitbucket.org/fenics-project/ffc/downloads/ffc-${version}.tar.gz";
+      sha256 = "1zdg6pziss4va74pd7jjl8sc3ya2gmhpypccmyd8p7c66ji23y2g";
+    };
+    nativeBuildInputs = [
+      pybind11
+    ];
+    propagatedBuildInputs = [
+      dijitso
+      fiat
+      numpy
+      six
+      sympy
+      ufl
+      setuptools
+    ];
+    checkInputs = [ pytest ];
+    preCheck = ''
+      export HOME=$PWD
+      rm test/unit/ufc/finite_element/test_evaluate.py
+    '';
+    checkPhase = ''
+      runHook preCheck
+      py.test test/unit/
+      runHook postCheck
+    '';
+    meta = {
+      description = "A compiler for finite element variational forms";
+      homepage = "https://fenicsproject.org/";
+      platforms = lib.platforms.all;
+      license = lib.licenses.lgpl3;
+    };
+  };
+  dolfin = stdenv.mkDerivation {
+    pname = "dolfin";
+    inherit version;
+    src = fetchurl {
+      url = "https://bitbucket.org/fenics-project/dolfin/downloads/dolfin-${version}.tar.gz";
+      sha256 = "0kbyi4x5f6j4zpasch0swh0ch81w2h92rqm1nfp3ydi4a93vky33";
+    };
+    patches = [
+      (fetchpatch {
+        name = "fix-double-prefix.patch";
+        url = "https://bitbucket.org/josef_kemetmueller/dolfin/commits/328e94acd426ebaf2243c072b806be3379fd4340/raw";
+        sha256 = "1zj7k3y7vsx0hz3gwwlxhq6gdqamqpcw90d4ishwx5ps5ckcsb9r";
+      })
+    ];
+    propagatedBuildInputs = [
+      dijitso
+      fiat
+      numpy
+      six
+      ufl
+    ];
+    nativeBuildInputs = [
+      cmake
+      doxygen
+      pkg-config
+    ];
+    buildInputs = [
+      boost
+      dijitso
+      eigen
+      ffc
+      fiat
+      hdf5
+      mpi
+      numpy
+      blas
+      lapack
+      ply
+      python
+      scotch
+      six
+      sphinx
+      suitesparse
+      swig
+      sympy
+      ufl
+      zlib
+    ];
+    cmakeFlags = [
+      "-DDOLFIN_CXX_FLAGS=-std=c++11"
+      "-DDOLFIN_AUTO_DETECT_MPI=ON"
+      "-DDOLFIN_ENABLE_CHOLMOD=ON"
+      "-DDOLFIN_ENABLE_DOCS=ON"
+      "-DDOLFIN_ENABLE_HDF5=ON"
+      "-DDOLFIN_ENABLE_MPI=ON"
+      "-DDOLFIN_ENABLE_SCOTCH=ON"
+      "-DDOLFIN_ENABLE_UMFPACK=ON"
+      "-DDOLFIN_ENABLE_ZLIB=ON"
+      "-DDOLFIN_SKIP_BUILD_TESTS=ON" # Otherwise SCOTCH is not found
+      # TODO: Enable the following features
+      "-DDOLFIN_ENABLE_PARMETIS=OFF"
+      "-DDOLFIN_ENABLE_PETSC=OFF"
+      "-DDOLFIN_ENABLE_SLEPC=OFF"
+      "-DDOLFIN_ENABLE_TRILINOS=OFF"
+    ];
+    installCheckPhase = ''
+      source $out/share/dolfin/dolfin.conf
+      make runtests
+    '';
+    meta = {
+      description = "The FEniCS Problem Solving Environment in Python and C++";
+      homepage = "https://fenicsproject.org/";
+      license = lib.licenses.lgpl3;
+    };
+  };
+  python-dolfin = pythonPackages.buildPythonPackage rec {
+    pname = "dolfin";
+    inherit version;
+    disabled = pythonPackages.isPy27;
+    src = dolfin.src;
+    sourceRoot = "${pname}-${version}/python";
+    nativeBuildInputs = [
+      pybind11
+      cmake
+    ];
+    dontUseCmakeConfigure = true;
+    preConfigure = ''
+      export CMAKE_PREFIX_PATH=${pybind11}/share/cmake/pybind11:$CMAKE_PREFIX_PATH
+      substituteInPlace setup.py --replace "pybind11==2.2.4" "pybind11"
+      substituteInPlace dolfin/jit/jit.py \
+        --replace 'pkgconfig.exists("dolfin")' 'pkgconfig.exists("${dolfin}/lib/pkgconfig/dolfin.pc")' \
+        --replace 'pkgconfig.parse("dolfin")' 'pkgconfig.parse("${dolfin}/lib/pkgconfig/dolfin.pc")'
+    '';
+    buildInputs = [
+      dolfin
+      boost
+    ];
+
+    propagatedBuildInputs = [
+      dijitso
+      ffc
+      mpi4py
+      numpy
+      ufl
+      pythonPackages.pkgconfig
+      pythonPackages.pybind11
+    ];
+    doCheck = false; # Tries to orte_ess_init and call ssh to localhost
+    passthru.tests = { inherit (nixosTests) fenics; };
+    meta = {
+      description = "Python bindings for the DOLFIN FEM compiler";
+      homepage = "https://fenicsproject.org/";
+      platforms = lib.platforms.all;
+      license = lib.licenses.lgpl3;
+    };
+  };
+in python-dolfin
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a07866054b74..c3a229827fef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2877,7 +2877,7 @@ in {
 
   feedparser = callPackage ../development/python-modules/feedparser { };
 
-  fenics = callPackage ../development/libraries/science/math/fenics {
+  fenics = callPackage ../development/python-modules/fenics {
     hdf5 = pkgs.hdf5_1_10;
     boost = pkgs.boost169;
   };

From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/16] dolfin: init at 2019.1.0
Date: Sun, 07 Feb 2021 04:40:39 +0000
Message-ID: <112262.patch.9d568995a5f8@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/9d568995a5f849a015bf7d7cbdf0c512a1da0c66
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove unneeded comment listing required python packages

dolfin: get licenses correct

dolfin: use with lib

dolfin: correct licenses
---
 pkgs/development/libraries/dolfin/default.nix | 106 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/libraries/dolfin/default.nix

diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
new file mode 100644
index 000000000000..4f8602fb30bf
--- /dev/null
+++ b/pkgs/development/libraries/dolfin/default.nix
@@ -0,0 +1,106 @@
+{ stdenv
+, lib
+, fetchurl
+, fetchpatch
+# - Python Dependencies
+, python3
+, python3Packages
+# Package Building
+, pkg-config
+, cmake
+, boost
+, eigen
+, hdf5
+, mpi
+, scotch
+, swig
+, zlib
+# Documentation Building
+, doxygen
+# Linear-Algebra
+, blas, lapack, suitesparse
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dolfin";
+  version = "2019.1.0";
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fenics-project/dolfin/downloads/${pname}-${version}.tar.gz";
+    sha256 = "0kbyi4x5f6j4zpasch0swh0ch81w2h92rqm1nfp3ydi4a93vky33";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "fix-double-prefix.patch";
+      url = "https://bitbucket.org/josef_kemetmueller/dolfin/commits/328e94acd426ebaf2243c072b806be3379fd4340/raw";
+      sha256 = "1zj7k3y7vsx0hz3gwwlxhq6gdqamqpcw90d4ishwx5ps5ckcsb9r";
+    })
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    dijitso
+    fiat
+    numpy
+    six
+    ufl
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    python3Packages.dijitso
+    eigen
+    python3Packages.ffc
+    python3Packages.fiat
+    hdf5
+    mpi
+    python3Packages.numpy
+    blas
+    lapack
+    python3Packages.ply
+    python3
+    scotch
+    python3Packages.six
+    python3Packages.sphinx
+    suitesparse
+    swig
+    python3Packages.sympy
+    python3Packages.ufl
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DDOLFIN_CXX_FLAGS=-std=c++11"
+    "-DDOLFIN_AUTO_DETECT_MPI=ON"
+    "-DDOLFIN_ENABLE_CHOLMOD=ON"
+    "-DDOLFIN_ENABLE_DOCS=ON"
+    "-DDOLFIN_ENABLE_HDF5=ON"
+    "-DDOLFIN_ENABLE_MPI=ON"
+    "-DDOLFIN_ENABLE_SCOTCH=ON"
+    "-DDOLFIN_ENABLE_UMFPACK=ON"
+    "-DDOLFIN_ENABLE_ZLIB=ON"
+    "-DDOLFIN_SKIP_BUILD_TESTS=ON" # Otherwise SCOTCH is not found
+    # TODO: Enable the following features
+    "-DDOLFIN_ENABLE_PARMETIS=OFF"
+    "-DDOLFIN_ENABLE_PETSC=OFF"
+    "-DDOLFIN_ENABLE_SLEPC=OFF"
+    "-DDOLFIN_ENABLE_TRILINOS=OFF"
+  ];
+
+  installCheckPhase = ''
+    source $out/share/dolfin/dolfin.conf
+    make runtests
+  '';
+
+  meta = with lib; {
+    description = "The FEniCS Problem Solving Environment in Python and C++";
+    homepage = "https://fenicsproject.org/";
+    license = with licenses; [ lgpl3Plus ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 714d8b56c80a..e49c124375f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14401,6 +14401,8 @@ in
 
   dssi = callPackage ../development/libraries/dssi {};
 
+  dolfin = callPackage ../development/libraries/dolfin {};
+
   duckdb = callPackage ../development/libraries/duckdb {};
 
   duckstation = libsForQt5.callPackage ../misc/emulators/duckstation {};

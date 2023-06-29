From: "Alexander Kiselyov" <aleksandr.kiselyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hypre: init at 2.28.0
Date: Thu, 29 Jun 2023 22:21:01 +0000
Message-ID: <240611.patch.01d045e27736@nixpkgs.nixlore.dev>
In-Reply-To: <240611@nixpkgs.nixlore.dev>
References: <240611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240611/commits/01d045e27736a4db03ee03cab0d6384d0b9dabd1
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/hypre/default.nix  | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/hypre/default.nix

diff --git a/pkgs/development/libraries/science/math/hypre/default.nix b/pkgs/development/libraries/science/math/hypre/default.nix
new file mode 100644
index 000000000000..65a0a254386e
--- /dev/null
+++ b/pkgs/development/libraries/science/math/hypre/default.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, mpi
+, blas
+, lapack
+, openssh
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hypre";
+  version = "2.28.0";
+  # For version info for PETSc, see petsc/config/BuildSystem/config/packages/hypre.py
+
+  src = fetchFromGitHub {
+    owner = "hypre-space";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-/k2ijrre1xYT5cYrW4QbH3spgifWErXE7CnQFH01cnI=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ mpi blas lapack ];
+  checkInputs = lib.optionals (mpi.pname == "openmpi") [ openssh ];
+
+  cmakeDir = "../src";
+  cmakeFlags = [
+    "-DHYPRE_BUILD_TESTS=ON"
+    "-DHYPRE_ENABLE_HYPRE_BLAS=OFF"
+    "-DHYPRE_ENABLE_HYPRE_LAPACK=OFF"
+  ];
+
+  doCheck = true;
+  # Checks taken from the global Makefile, target `check`
+  checkPhase = ''
+    runHook preCheck
+
+    TESTS="ij struct sstruct"
+    cp $src/src/test/TEST_sstruct/sstruct.in.default .
+    for test_name in $TESTS; do
+      [ -n "$($PWD/test/$test_name > /dev/null)" ] && exit 1
+    done
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Parallel solvers for sparse linear systems featuring multigrid methods";
+    homepage = "https://www.llnl.gov/casc/hypre/";
+    downloadPage = "https://github.com/hypre-space/hypre/releases";
+    license = with lib.licenses; [ mit asl20 ];
+    maintainers = with lib.maintainers; [ yl3dy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c04460b7738c..6b156c015b09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38195,6 +38195,8 @@ with pkgs;
 
   gurobi = callPackage ../applications/science/math/gurobi { };
 
+  hypre = callPackage ../development/libraries/science/math/hypre { };
+
   jags = callPackage ../applications/science/math/jags { };
 
   labplot = libsForQt5.callPackage ../applications/science/math/labplot { };

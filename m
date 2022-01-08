From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 18:05:45 +0000
Message-ID: <154026.patch.e23f5501d6a0@nixpkgs.nixlore.dev>
In-Reply-To: <154026@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026/commits/e23f5501d6a0686a1062ac663bf5d231f7e6856d
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cylp/default.nix           | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/cylp/default.nix

diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
new file mode 100644
index 000000000000..c139f90a3062
--- /dev/null
+++ b/pkgs/development/python-modules/cylp/default.nix
@@ -0,0 +1,79 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, cython
+, pkg-config
+, cbc
+, bzip2
+, zlib
+, numpy
+, scipy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "cylp";
+  version = "0.91.4";
+
+  src = fetchFromGitHub {
+    owner = "coin-or";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-m09s+QrkLGtF83tDLNjU4ECOqgW5RT0h9+fSwDeADag=";
+  };
+
+  nativeBuildInputs = [
+    cython
+    pkg-config
+  ];
+
+  buildInputs = [
+    cbc
+    bzip2
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+  ];
+
+  # Leak some memory, reverting this commit. Otherwise there's a segfault
+  # that's being debugged in https://github.com/coin-or/CyLP/issues/105
+  postPatch = ''
+    substituteInPlace cylp/cy/CyClpSimplex.pyx --replace \
+      'del self.CppSelf' \
+      'pass'
+  '';
+
+  # CyLP ships pre-generated cython-created c++ files even on github. For nixpkgs
+  # it's preferable to regenerate the C++ files from the actual cython source code,
+  # which this flag does for their build system.
+  preBuild = ''
+    export CYLP_USE_CYTHON=1
+  '';
+
+  checkInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "cylp" ];
+  pytestFlagsArray = [ "-s" ];
+
+  # pytest gets confused by local imports if run from the base directory.
+  preCheck = ''
+    cd cylp/tests
+    rm __init__.py
+  '';
+
+  # This commit removes a function used in each of the tests in this file, so the tests
+  # are just broken.
+  # https://github.com/coin-or/CyLP/commit/e5bab3cca81c0ad9886bcd8127923a436bcdaf9b
+  disabledTestPaths = [
+    "test_MIP.py"
+  ];
+
+  meta = with lib; {
+    description = "Python interface to COIN-OR's Linear and mixed-integer program solvers (CLP, CBC, and CGL)";
+    homepage = "https://github.com/coin-or/CyLP";
+    maintainers = with maintainers; [ rmcgibbo ];
+    license = licenses.epl20;
+   };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e8075885a75..28fdcc8ca702 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1918,6 +1918,8 @@ in {
 
   cyclonedx-python-lib = callPackage ../development/python-modules/cyclonedx-python-lib { };
 
+  cylp = callPackage ../development/python-modules/cylp { };
+
   cymem = callPackage ../development/python-modules/cymem { };
 
   cypari2 = callPackage ../development/python-modules/cypari2 { };

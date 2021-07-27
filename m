From: "Vladimir Korolev" <balodja@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.fmpy: init at 0.3.1
Date: Tue, 27 Jul 2021 21:52:37 +0000
Message-ID: <131741.patch.6ff611ce4106@nixpkgs.nixlore.dev>
In-Reply-To: <131741@nixpkgs.nixlore.dev>
References: <131741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131741/commits/6ff611ce41067cc3db7047aaa4d63a59965841e8
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fmpy/default.nix           | 119 ++++++++++++++++++
 .../python-modules/fmpy/libraries.py          |  11 ++
 pkgs/top-level/python-packages.nix            |  14 +++
 3 files changed, 144 insertions(+)
 create mode 100644 pkgs/development/python-modules/fmpy/default.nix
 create mode 100644 pkgs/development/python-modules/fmpy/libraries.py

diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
new file mode 100644
index 000000000000..0abda60d3d31
--- /dev/null
+++ b/pkgs/development/python-modules/fmpy/default.nix
@@ -0,0 +1,119 @@
+{ lib
+, stdenv
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, cvode
+, cmake
+, attrs
+, lark-parser
+, lxml
+, rpclib
+, msgpack
+, numpy
+, scipy
+, pytz
+, dask
+, requests
+, matplotlib
+, pyqt5
+, pyqtgraph
+, notebook
+, plotly
+}:
+
+buildPythonPackage rec {
+  pname = "FMPy";
+  version = "0.3.1";
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "CATIA-Systems";
+    repo = "FMPy";
+    rev = "v${version}";
+    sha256 = "0ig08323id84nd9y272hyccky33my2nlhl44m41fxnkrg6xq7z3m";
+  };
+
+  nativeBuildInputs = [ cmake pyqt5 ];
+
+  propagatedBuildInputs = [
+    attrs
+    lark-parser
+    lxml
+    msgpack
+    numpy
+    scipy
+    pytz
+    dask
+    requests
+    matplotlib
+    pyqt5
+    pyqtgraph
+    notebook
+    plotly
+    rpclib
+    cvode
+  ];
+
+  dontUseCmakeConfigure = true;
+  dontUseCmakeBuildDir = true;
+
+  postPatch = ''
+    substitute ${./libraries.py} ./fmpy/sundials/libraries.py \
+        --subst-var-by cvode ${cvode}
+  '';
+
+  # Don't run upstream build scripts as they are too specialized.
+  # And don't build sundials because it is already built.
+  preBuild =
+    let
+      platform = if stdenv.isDarwin then "darwin" else "linux";
+    in
+    ''
+      # Don't reproduce the full build_cvode.py, just two items:
+      # 1. The cswrapper (Model Exchange -> Co-Simulation wrapper).
+      cmakeFlags="-DCVODE_INSTALL_DIR=${cvode} -S cswrapper -B cswrapper/build"
+      cmakeConfigurePhase
+      cmake --build cswrapper/build --config Release
+
+      # 2. fmpy logger.
+      cmakeFlags="-S fmpy/logging -B fmpy/logging/build"
+      cmakeConfigurePhase
+      cmake --build fmpy/logging/build --config Release
+
+      # The reproduction of build_fmucontainer.py:
+      cmakeFlags="-S fmpy/fmucontainer -B fmpy/fmucontainer/${platform}"
+      cmakeConfigurePhase
+      cmake --build fmpy/fmucontainer/${platform} --config Release
+    '' + lib.optionalString stdenv.isLinux ''
+      # The reproduction of build_remoting.py
+      cmakeFlags="-S remoting -B remoting/linux64 -D RPCLIB=${rpclib}"
+      cmakeConfigurePhase
+      cmake --build remoting/linux64 --config Release
+    '';
+
+  # Some of tests are supposed to be failing in upstream, so we don't use
+  # them for package verification at the moment.
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "fmpy"
+    "fmpy.cross_check"
+    "fmpy.cswrapper"
+    "fmpy.examples"
+    "fmpy.fmucontainer"
+    "fmpy.logging"
+    "fmpy.gui"
+    "fmpy.gui.generated"
+    "fmpy.ssp"
+    "fmpy.sundials"
+  ];
+
+  meta = with lib; {
+    description = "A free Python library to simulate Functional Mock-up Units (FMUs)";
+    homepage = "https://github.com/CATIA-Systems/FMPy";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ balodja ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/development/python-modules/fmpy/libraries.py b/pkgs/development/python-modules/fmpy/libraries.py
new file mode 100644
index 000000000000..7bed192e3b45
--- /dev/null
+++ b/pkgs/development/python-modules/fmpy/libraries.py
@@ -0,0 +1,11 @@
+from ctypes import cdll
+import os
+from fmpy import sharedLibraryExtension
+
+library_dir = '@cvode@'
+
+# load SUNDIALS shared libraries
+sundials_nvecserial     = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_nvecserial'     + sharedLibraryExtension))
+sundials_sunmatrixdense = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_sunmatrixdense' + sharedLibraryExtension))
+sundials_sunlinsoldense = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_sunlinsoldense' + sharedLibraryExtension))
+sundials_cvode          = cdll.LoadLibrary(os.path.join(library_dir, 'lib', 'libsundials_cvode'          + sharedLibraryExtension))
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8169495a3e16..4176381bac07 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2559,6 +2559,20 @@ in {
 
   flux-led = callPackage ../development/python-modules/flux-led { };
 
+  fmpy = callPackage ../development/python-modules/fmpy {
+    cvode = callPackage ../development/libraries/sundials rec {
+      lapackSupport = false;
+      lapack = { isILP64 = stdenv.hostPlatform.is64bit; };
+      blas = lapack;
+      kluSupport = false;
+      enableCvodes = false;
+      enableArkode = false;
+      enableIda = false;
+      enableIdas = false;
+      enableKinsol = false;
+    };
+  };
+
   fn = callPackage ../development/python-modules/fn { };
 
   fnvhash = callPackage ../development/python-modules/fnvhash { };

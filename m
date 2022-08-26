From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.pyg4ometry: init at 1.0.2
Date: Fri, 26 Aug 2022 21:57:11 +0000
Message-ID: <188437.patch.e6680affe9ad@nixpkgs.nixlore.dev>
In-Reply-To: <188437@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437/commits/e6680affe9ad4207a8eccfaa9aba010cb5c4c185
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyg4ometry/default.nix     | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyg4ometry/default.nix

diff --git a/pkgs/development/python-modules/pyg4ometry/default.nix b/pkgs/development/python-modules/pyg4ometry/default.nix
new file mode 100644
index 000000000000..a63073ccc4db
--- /dev/null
+++ b/pkgs/development/python-modules/pyg4ometry/default.nix
@@ -0,0 +1,102 @@
+{ lib
+, buildPythonPackage
+, python
+, fetchFromBitbucket
+, gitpython
+, antlr4-python3-runtime
+, boost
+, cgal
+, configparser
+, cython
+, gmp
+, matplotlib
+, mpfr
+, networkx
+, pandas
+, pybind11
+, pypandoc
+, root
+, scipy
+, sympy
+, testtools
+, vtk
+}:
+
+buildPythonPackage rec {
+  pname = "pyg4ometry";
+  version = "1.0.2";
+  format = "pyproject";
+
+  src = fetchFromBitbucket {
+    owner = "jairhul";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-27AzL6189Et9alYRdSm+CPT+4VYDMSfY2oPRLdgUOBo=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "plat = build_ext.get_platform()+'-'+build_ext.get_python_version()" \
+                "plat = build_ext.get_platform()+'-'+sys.implementation.cache_tag" \
+      --replace "incPath = findPackage" "#" \
+      --replace "libPath = findPackage" "#" \
+      --replace 'print("Using include paths : ",incPath)' "" \
+      --replace 'print("Using library paths : ",libPath)' "" \
+      --replace "libraries = ['mpfr','gmp']," "libraries = ['mpfr','gmp', 'CGAL']," \
+      --replace "/opt/local" "/nowhere" \
+      --replace "antlr4-python3-runtime==4.7.1" "antlr4-python3-runtime" \
+      --replace '"vtk",' "" # requires vtk_9 with VTK_WHEEL_BUILD=ON
+  '';
+
+  nativeBuildInputs = [
+    gitpython
+    cython
+    pypandoc
+    testtools
+  ];
+  buildInputs = [
+    boost
+    cgal
+    gmp
+    mpfr
+    pybind11
+  ];
+  propagatedBuildInputs = [
+    antlr4-python3-runtime
+    configparser
+    matplotlib
+    networkx
+    pandas
+    scipy
+    sympy
+    vtk
+  ];
+  checkInputs = [
+    root
+  ];
+
+  doCheck = true;
+  # gdml fails with git.exc.InvalidGitRepositoryError
+  # paraview requires paraview
+  preCheck = ''
+    substituteInPlace pyg4ometry/test/runTests.py \
+      --replace "from gdml                   import GdmlLoadTests" "" \
+      --replace "from paraviewExport         import VtkExporter" ""
+  '';
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} pyg4ometry/test/runTests.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "pyg4ometry" ];
+
+  meta = with lib; {
+    description = "A package to create, load, write and visualise solid geometry for particle tracking simulations";
+    homepage = "http://www.pp.rhul.ac.uk/bdsim/pyg4ometry/";
+    license = with licenses; gpl3Only;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad48d07ba5d8..6b795cd11a28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7799,6 +7799,8 @@ self: super: with self; {
 
   pyfreedompro = callPackage ../development/python-modules/pyfreedompro { };
 
+  pyg4ometry = callPackage ../development/python-modules/pyg4ometry { };
+
   pygments-style-github = callPackage ../development/python-modules/pygments-style-github { };
 
   pygnmi = callPackage ../development/python-modules/pygnmi { };

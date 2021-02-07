From: "Karl Hallsby" <karl@hallsby.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python.pkgs.ffc: init at dolfin's version
Date: Sun, 07 Feb 2021 04:40:41 +0000
Message-ID: <112262.patch.9d1212770ecb@nixpkgs.nixlore.dev>
In-Reply-To: <112262@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262/commits/9d1212770ecb4f686be818b8d30fb48005acc67c
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python.pkgs.ffc: get licenses correct

python.pkgs.ffc: use with lib

python.pkgs.ffc: correct licenses

python.pkgs.ffc: add pythonImportsCheck
---
 .../python-modules/ffc/default.nix            | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/ffc/default.nix

diff --git a/pkgs/development/python-modules/ffc/default.nix b/pkgs/development/python-modules/ffc/default.nix
new file mode 100644
index 000000000000..ed1aa9aa8f69
--- /dev/null
+++ b/pkgs/development/python-modules/ffc/default.nix
@@ -0,0 +1,53 @@
+{ stdenv
+, lib
+, fetchurl
+, python3Packages
+, dolfin
+}:
+
+with python3Packages;
+
+buildPythonPackage rec {
+  pname = "ffc";
+  inherit (dolfin) version;
+
+  src = fetchurl {
+    url = "https://bitbucket.org/fenics-project/ffc/downloads/ffc-${version}.tar.gz";
+    sha256 = "1zdg6pziss4va74pd7jjl8sc3ya2gmhpypccmyd8p7c66ji23y2g";
+  };
+
+  nativeBuildInputs = [
+    pybind11
+  ];
+
+  propagatedBuildInputs = [
+    dijitso
+    fiat
+    numpy
+    six
+    sympy
+    ufl
+    setuptools
+  ];
+
+  checkInputs = [ pytest ];
+
+  preCheck = ''
+    export HOME=$PWD
+    rm test/unit/ufc/finite_element/test_evaluate.py
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    py.test test/unit/
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [ "ffc" ];
+
+  meta = with lib; {
+    description = "A compiler for finite element variational forms";
+    homepage = "https://fenicsproject.org/";
+    license = with licenses; [ lgpl3Plus ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5daf81d22023..5f79a16e9d63 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2363,6 +2363,8 @@ in {
     hdf5 = pkgs.hdf5_1_10;
   };
 
+  ffc = callPackage ../development/python-modules/ffc { };
+
   ffmpeg-python = callPackage ../development/python-modules/ffmpeg-python { };
 
   ffmpeg-progress-yield = callPackage ../development/python-modules/ffmpeg-progress-yield { };

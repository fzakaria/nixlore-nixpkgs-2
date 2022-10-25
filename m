From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cgal-swig-bindings: init at unstable-2022-03-28
Date: Tue, 25 Oct 2022 19:35:24 +0000
Message-ID: <197784.patch.46296882a8a5@nixpkgs.nixlore.dev>
In-Reply-To: <197784@nixpkgs.nixlore.dev>
References: <197784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197784/commits/46296882a8a560f97e7e64627298016af2afd79e
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cgal-swig-bindings/default.nix            | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/cgal-swig-bindings/default.nix

diff --git a/pkgs/development/python-modules/cgal-swig-bindings/default.nix b/pkgs/development/python-modules/cgal-swig-bindings/default.nix
new file mode 100644
index 000000000000..395eab1d1f41
--- /dev/null
+++ b/pkgs/development/python-modules/cgal-swig-bindings/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, boost
+, cgal_5
+, cmake
+, eigen
+, gmp
+, mpfr
+, numpy
+, pytestCheckHook
+, swig
+, zlib
+}:
+
+buildPythonPackage rec {
+  pname = "cgal-swig-bindings";
+  version = "unstable-2022-03-28";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "CGAL";
+    repo = "cgal-swig-bindings";
+    rev = "422c3e2a3230e478dd609e1dc44d6529e2bc963d";
+    hash = "sha256-OBPm/VCeqGskmpkgaYWHuGhaDycOOTyWDhPt1Bi8Zns=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    numpy
+    swig
+  ];
+  buildInputs = [
+    boost
+    cgal_5
+    eigen
+    gmp
+    mpfr
+    zlib
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [
+    "CGAL.CGAL_Kernel"
+    "CGAL.CGAL_Triangulation_3"
+  ];
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "CGAL bindings using SWIG";
+    homepage = "https://github.com/CGAL/cgal-swig-bindings";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ veprbl ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac7aea67d2e7..d2018bcf3daf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1745,6 +1745,8 @@ in {
 
   cftime = callPackage ../development/python-modules/cftime { };
 
+  cgal-swig-bindings = callPackage ../development/python-modules/cgal-swig-bindings { };
+
   cgen = callPackage ../development/python-modules/cgen { };
 
   cgroup-utils = callPackage ../development/python-modules/cgroup-utils { };

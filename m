From: "JCoMcL" <rapcyss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cgal: init at unstable-20220516
Date: Mon, 16 May 2022 15:49:29 +0000
Message-ID: <173278.patch.4890f52af348@nixpkgs.nixlore.dev>
In-Reply-To: <173278@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278/commits/4890f52af3487ff79101800ac17a5af8cc70f46c
X-GitHub-Login: JCoMcL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cgal/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/cgal/default.nix

diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
new file mode 100644
index 000000000000..2b3a0a151547
--- /dev/null
+++ b/pkgs/development/python-modules/cgal/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, python
+, toPythonModule
+, fetchFromGitHub
+, cmake
+, swig
+, cgal_5
+}:
+
+toPythonModule (stdenv.mkDerivation rec {
+  pname = "cgal";
+  version = "unstable-20220516";
+
+  src = fetchFromGitHub {
+    owner = "CGAL";
+    repo = "cgal-swig-bindings";
+    rev = version;
+    sha256 = "sha256-OBPm/VCeqGskmpkgaYWHuGhaDycOOTyWDhPt1Bi8Zns=";
+  };
+
+  buildInputs = [ cgal_5 python ] ++ cgal_5.buildInputs;
+  nativeBuildInputs = [ cmake swig ];
+
+  cmakeFlags =  [
+    "-DCGAL_DIR=${cgal_5}/lib/cmake/CGAL"
+    "-DBUILD_JAVA=OFF"
+    "-DPYTHON_OUTDIR_PREFIX=${placeholder "out"}/${python.sitePackages}/CGAL"
+  ];
+
+  meta = with lib; {
+    description = "CGAL bindings using SWIG";
+    homepage = "https://github.com/CGAL/cgal-swig-bindings";
+    license = licenses.gpl3Plus;
+  };
+})
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e25e0968fa7d..db781a0fce3f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1581,6 +1581,8 @@ in {
 
   cftime = callPackage ../development/python-modules/cftime { };
 
+  cgal = callPackage ../development/python-modules/cgal { };
+
   cgen = callPackage ../development/python-modules/cgen { };
 
   cgroup-utils = callPackage ../development/python-modules/cgroup-utils { };

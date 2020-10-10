From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gmsh: add python api
Date: Sat, 10 Oct 2020 09:12:15 +0000
Message-ID: <100135.patch.adcbf6b2d305@nixpkgs.nixlore.dev>
In-Reply-To: <100135@nixpkgs.nixlore.dev>
References: <100135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100135/commits/adcbf6b2d305fb8c2ab6c514197857abd0898fd9
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/gmsh/default.nix             |  4 +++
 .../python-modules/gmsh/add_setup.patch       |  9 +++++++
 .../python-modules/gmsh/default.nix           | 27 +++++++++++++++++++
 .../python-modules/gmsh/fix_paths.patch       | 12 +++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 5 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/gmsh/add_setup.patch
 create mode 100644 pkgs/development/python-modules/gmsh/default.nix
 create mode 100644 pkgs/development/python-modules/gmsh/fix_paths.patch

diff --git a/pkgs/applications/science/math/gmsh/default.nix b/pkgs/applications/science/math/gmsh/default.nix
index db7e238e8ded..140c68355128 100644
--- a/pkgs/applications/science/math/gmsh/default.nix
+++ b/pkgs/applications/science/math/gmsh/default.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake gfortran ];
 
+  cmakeFlags = [
+    "-DENABLE_BUILD_DYNAMIC=1"
+  ];
+
   meta = {
     description = "A three-dimensional finite element mesh generator";
     homepage = "http://gmsh.info/";
diff --git a/pkgs/development/python-modules/gmsh/add_setup.patch b/pkgs/development/python-modules/gmsh/add_setup.patch
new file mode 100644
index 000000000000..794c9ff5bc3d
--- /dev/null
+++ b/pkgs/development/python-modules/gmsh/add_setup.patch
@@ -0,0 +1,9 @@
+diff --git a/setup.py b/setup.py
+new file mode 100644
+index 0000000..b908cbe
+--- /dev/null
++++ b/setup.py
+@@ -0,0 +1,3 @@
++import setuptools
++
++setuptools.setup( name='gmsh', py_modules=['gmsh'] )
diff --git a/pkgs/development/python-modules/gmsh/default.nix b/pkgs/development/python-modules/gmsh/default.nix
new file mode 100644
index 000000000000..cd883e6b1c13
--- /dev/null
+++ b/pkgs/development/python-modules/gmsh/default.nix
@@ -0,0 +1,27 @@
+{ stdenv
+, buildPythonPackage
+, substituteAll
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname = "gmsh";
+  version = pkgs.gmsh.version;
+  src = pkgs.gmsh.src;
+  sourceRoot = "gmsh-${pkgs.gmsh.version}-source/api";
+
+  patches = [
+    ./add_setup.patch
+    (substituteAll {
+      src = ./fix_paths.patch;
+      gmshdir = stdenv.lib.getLib pkgs.gmsh;
+    })
+  ];
+
+  meta = {
+    description = "Python API for Gmsh";
+    homepage = pkgs.gmsh.meta.homepage;
+    license = pkgs.gmsh.meta.license;
+    maintainers = with stdenv.lib.maintainers; [ wulfsta ];
+  };
+}
diff --git a/pkgs/development/python-modules/gmsh/fix_paths.patch b/pkgs/development/python-modules/gmsh/fix_paths.patch
new file mode 100644
index 000000000000..9f4348c9c759
--- /dev/null
+++ b/pkgs/development/python-modules/gmsh/fix_paths.patch
@@ -0,0 +1,12 @@
+diff --exclude '*~' -ruN a/gmsh.py b/gmsh.py                                                         
+--- a/gmsh.py
++++ b/gmsh.py
+@@ -25,7 +25,7 @@
+ __version__ = GMSH_API_VERSION
+ 
+ oldsig = signal.signal(signal.SIGINT, signal.SIG_DFL)
+-libdir = os.path.dirname(os.path.realpath(__file__))
++libdir = "@gmshdir@/lib/"
+ if platform.system() == "Windows":
+     libpath = os.path.join(libdir, "gmsh-4.6.dll")
+ elif platform.system() == "Darwin":
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9211bc7032ac..7fba5474191a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2385,6 +2385,8 @@ in {
 
   gmpy = callPackage ../development/python-modules/gmpy { };
 
+  gmsh = callPackage ../development/python-modules/gmsh { };
+
   gmusicapi = callPackage ../development/python-modules/gmusicapi { };
 
   gnureadline = callPackage ../development/python-modules/gnureadline { };

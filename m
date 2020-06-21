From: "ccellado" <annplague@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pyvips: some changes and checking
Date: Sun, 21 Jun 2020 02:51:58 +0000
Message-ID: <91209.patch.6e4d4918608b@nixpkgs.nixlore.dev>
In-Reply-To: <91209@nixpkgs.nixlore.dev>
References: <91209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91209/commits/6e4d4918608b1310318ab4294e03acf3e56a2f4c
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvips/default.nix         | 52 +++++++------------
 1 file changed, 19 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
index e7c3a8317141..86e78d62c8ca 100644
--- a/pkgs/development/python-modules/pyvips/default.nix
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -1,17 +1,5 @@
-{ buildPythonPackage
-, fetchPypi
-, python
-, pytestrunner
-, gcc
-, glib
-, python3Packages
-, pkgconfig
-, stdenv
-, cython
-, libffi
-, vips
-,
-}:
+{ buildPythonPackage, fetchPypi, python, pytestrunner, gcc, glib
+, python3Packages, pkgconfig, stdenv, cython, libffi, vips, }:
 
 buildPythonPackage rec {
 
@@ -21,39 +9,37 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-      sha256 = "1kknp9nx0vj9bj2vp0rxr177d3aahvjwj2q59pb76wvw2xnm542y";
+    sha256 = "1kknp9nx0vj9bj2vp0rxr177d3aahvjwj2q59pb76wvw2xnm542y";
   };
 
+  outputs = [ "out" "dev" ];
+
   checkInputs = [ pytestrunner pkgconfig ];
 
-  buildInputs = [
-                  vips
-                  vips.dev
-                  libffi
-                  gcc
-                  glib
-                  python3Packages.pytestrunner
-                  python3Packages.pkgconfig
-                  python3Packages.cffi
-                ];
+  nativeBuildInputs = [ vips.dev libffi gcc glib.dev glib ];
 
-  propagatedBuildInputs = [
-                ];
+  buildInputs = [
+    python3Packages.pytestrunner
+    python3Packages.pkgconfig
+    python3Packages.cffi
+    vips.dev
+    glib.dev
+  ];
 
-  # Tests cannot import pyfftw. pyfftw works fine though.
+  propagatedBuildInputs = [ ];
 
   doCheck = false;
 
-  postConfigure = ''
-    export LDFLAGS="-L${vips.dev}/lib"
-    export CFLAGS="-I${vips.dev}/include"
-  '';
+  pythonImportsCheck = [ "pyvips" ];
+
+  postConfigure =
+    "\n    export LD_LIBRARY_PATH=${glib.out}/lib:${vips.out}/lib\n  ";
 
   meta = {
     description = "A python wrapper for libvips";
     homepage = "https://github.com/libvips/pyvips";
     license = stdenv.lib.licenses.bsd3;
-    maintainers = with stdenv.lib.maintainers; [ ccellado ];
+    #maintainers = with stdenv.lib.maintainers; [ ccellado ];
     platforms = stdenv.lib.platforms.unix;
   };
 }

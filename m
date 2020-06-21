From: "ccellado" <annplague@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pyvips: init at 2.1.11
Date: Sun, 21 Jun 2020 02:51:57 +0000
Message-ID: <91209.patch.818dff00f406@nixpkgs.nixlore.dev>
In-Reply-To: <91209@nixpkgs.nixlore.dev>
References: <91209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91209/commits/818dff00f4061d218aee22ca938714b6263663d0
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyvips/default.nix         | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvips/default.nix

diff --git a/pkgs/development/python-modules/pyvips/default.nix b/pkgs/development/python-modules/pyvips/default.nix
new file mode 100644
index 000000000000..e7c3a8317141
--- /dev/null
+++ b/pkgs/development/python-modules/pyvips/default.nix
@@ -0,0 +1,59 @@
+{ buildPythonPackage
+, fetchPypi
+, python
+, pytestrunner
+, gcc
+, glib
+, python3Packages
+, pkgconfig
+, stdenv
+, cython
+, libffi
+, vips
+,
+}:
+
+buildPythonPackage rec {
+
+  pname = "pyvips";
+
+  version = "2.1.11";
+
+  src = fetchPypi {
+    inherit pname version;
+      sha256 = "1kknp9nx0vj9bj2vp0rxr177d3aahvjwj2q59pb76wvw2xnm542y";
+  };
+
+  checkInputs = [ pytestrunner pkgconfig ];
+
+  buildInputs = [
+                  vips
+                  vips.dev
+                  libffi
+                  gcc
+                  glib
+                  python3Packages.pytestrunner
+                  python3Packages.pkgconfig
+                  python3Packages.cffi
+                ];
+
+  propagatedBuildInputs = [
+                ];
+
+  # Tests cannot import pyfftw. pyfftw works fine though.
+
+  doCheck = false;
+
+  postConfigure = ''
+    export LDFLAGS="-L${vips.dev}/lib"
+    export CFLAGS="-I${vips.dev}/include"
+  '';
+
+  meta = {
+    description = "A python wrapper for libvips";
+    homepage = "https://github.com/libvips/pyvips";
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = with stdenv.lib.maintainers; [ ccellado ];
+    platforms = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c356700167eb..aecfbd3fcd2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1146,6 +1146,8 @@ in {
   PyChromecast = callPackage ../development/python-modules/pychromecast { };
 
   pycm = callPackage ../development/python-modules/pycm { };
+  
+  pyvips = callPackage ../development/python-modules/pyvips { };
 
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 

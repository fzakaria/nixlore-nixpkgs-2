From: "Jay Rovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] PyMatting: init at 1.1.8
Date: Sun, 14 May 2023 23:07:43 +0000
Message-ID: <231950.patch.7364255bb25a@nixpkgs.nixlore.dev>
In-Reply-To: <231950@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950/commits/7364255bb25a5d8d49b014a9ce72bd4dda89de92
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymatting/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymatting/default.nix

diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
new file mode 100644
index 000000000000..7ebcf9316fdc
--- /dev/null
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -0,0 +1,38 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, numpy
+, pillow
+, numba
+, scipy
+}:
+
+buildPythonPackage rec {
+  pname = "PyMatting";
+
+  version = "1.1.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-pzUI7wh0mWgx39KE47xjFRoJSE14n9EO3AP0mzFTKsw=";
+  };
+
+  propagatedBuildInputs = [
+    numba
+    numpy
+    pillow
+    scipy
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "PyMatting: A Python Library for Alpha Matting";
+    platforms = platforms.all;
+    homepage = "https://github.com/pymatting/pymatting";
+    downloadPage = "https://github.com/pymatting/pymatting/releases";
+    license = licenses.mit;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e97d9018a6f..51d65f345e41 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8739,6 +8739,8 @@ self: super: with self; {
 
   pymatgen-lammps = callPackage ../development/python-modules/pymatgen-lammps { };
 
+  pymatting = callPackage ../development/python-modules/pymatting { };
+
   pymaven-patch = callPackage ../development/python-modules/pymaven-patch { };
 
   pymavlink = callPackage ../development/python-modules/pymavlink { };

From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] python3Packages.PyInstaller: init at 4.3
Date: Mon, 05 Jul 2021 17:06:20 +0000
Message-ID: <129344.patch.a9e10daa84ba@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/a9e10daa84ba04175708489e217003b34293897d
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/PyInstaller/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/PyInstaller/default.nix

diff --git a/pkgs/development/python-modules/PyInstaller/default.nix b/pkgs/development/python-modules/PyInstaller/default.nix
new file mode 100644
index 000000000000..7f9f748eda37
--- /dev/null
+++ b/pkgs/development/python-modules/PyInstaller/default.nix
@@ -0,0 +1,27 @@
+{ lib, fetchPypi, python3Packages }:
+
+python3Packages.buildPythonPackage rec {
+  pname = "PyInstaller";
+  version = "4.3";
+
+  src = fetchPypi {
+    pname = "pyinstaller";
+    inherit version;
+    sha256 = "sha256-Xs+LvCMNcpinluUrt0W5Xu4Sh40UHxZFYSyZJG7NI/I=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    altgraph
+    pyinstaller-hooks-contrib
+    macholib
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Freeze (package) Python programs into stand-alone executables";
+    homepage = "http://www.pyinstaller.org";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ kranzes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6938db7d0518..4dc109875145 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5337,6 +5337,8 @@ in {
 
   pyisy = callPackage ../development/python-modules/pyisy { };
 
+  PyInstaller = callPackage ../development/python-modules/PyInstaller { };
+
   pyinstaller-hooks-contrib = callPackage ../development/python-modules/pyinstaller-hooks-contrib { };
 
   pykrakenapi = callPackage ../development/python-modules/pykrakenapi { };

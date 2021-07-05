From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Rename pkgs/development/python-modules/PyInstaller/default.nix to pkgs/development/python-modules/pyinstaller/default.nix
Date: Mon, 05 Jul 2021 17:06:26 +0000
Message-ID: <129344.patch.2e3d9cd1fda9@nixpkgs.nixlore.dev>
In-Reply-To: <129344@nixpkgs.nixlore.dev>
References: <129344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129344/commits/2e3d9cd1fda906af78a2472ebc6f0df4e7a0d845
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/PyInstaller/default.nix    | 27 -------------------
 .../python-modules/pyinstaller/default.nix    | 27 +++++++++++++++++++
 2 files changed, 27 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/PyInstaller/default.nix
 create mode 100644 pkgs/development/python-modules/pyinstaller/default.nix

diff --git a/pkgs/development/python-modules/PyInstaller/default.nix b/pkgs/development/python-modules/PyInstaller/default.nix
deleted file mode 100644
index 7f9f748eda37..000000000000
--- a/pkgs/development/python-modules/PyInstaller/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, fetchPypi, python3Packages }:
-
-python3Packages.buildPythonPackage rec {
-  pname = "PyInstaller";
-  version = "4.3";
-
-  src = fetchPypi {
-    pname = "pyinstaller";
-    inherit version;
-    sha256 = "sha256-Xs+LvCMNcpinluUrt0W5Xu4Sh40UHxZFYSyZJG7NI/I=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    altgraph
-    pyinstaller-hooks-contrib
-    macholib
-  ];
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Freeze (package) Python programs into stand-alone executables";
-    homepage = "http://www.pyinstaller.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ kranzes ];
-  };
-}
diff --git a/pkgs/development/python-modules/pyinstaller/default.nix b/pkgs/development/python-modules/pyinstaller/default.nix
new file mode 100644
index 000000000000..7f9f748eda37
--- /dev/null
+++ b/pkgs/development/python-modules/pyinstaller/default.nix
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

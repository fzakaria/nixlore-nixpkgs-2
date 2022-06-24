From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] move applications in to applications
Date: Fri, 24 Jun 2022 23:39:31 +0000
Message-ID: <178901.patch.8103ce90153b@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/8103ce90153b183b7ef186779bc5b4ca585c6bb9
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vpype/default.nix  | 63 +++++++++++++++++++
 .../applications/graphics/vsketch/default.nix | 63 +++++++++++++++++++
 .../python-modules/vpype/default.nix          | 63 -------------------
 .../python-modules/vsketch/default.nix        | 63 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 128 insertions(+), 128 deletions(-)
 create mode 100644 pkgs/applications/graphics/vpype/default.nix
 create mode 100644 pkgs/applications/graphics/vsketch/default.nix
 delete mode 100644 pkgs/development/python-modules/vpype/default.nix
 delete mode 100644 pkgs/development/python-modules/vsketch/default.nix

diff --git a/pkgs/applications/graphics/vpype/default.nix b/pkgs/applications/graphics/vpype/default.nix
new file mode 100644
index 000000000000..31da726db2f3
--- /dev/null
+++ b/pkgs/applications/graphics/vpype/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, asteval
+, cachetools
+, click
+, multiprocess
+, numpy
+, pnoise
+, scipy
+, setuptools
+, shapely
+, svgelements
+, svgwrite
+, tomli
+
+# gui dependencies
+, glcontext
+, matplotlib
+, moderngl
+, pillow
+, pyside2
+
+, poetry-core
+}:
+
+buildPythonPackage rec {
+  pname = "vpype";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    # https://github.com/abey79/vpype
+    owner = "abey79";
+    repo = "vpype";
+    rev = version;
+    sha256 = "sha256-eecLBUVH4TCqaMPNvoMB7E6VNTtBLeoEcDsFEliv1Ig=";
+  };
+
+  format = "pyproject";
+
+  propagatedBuildInputs = [
+    cachetools click multiprocess numpy pnoise shapely scipy setuptools
+    svgelements svgwrite tomli asteval
+
+    matplotlib glcontext moderngl pillow pyside2 
+
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'pnoise = "^0.1.0"' 'pnoise = "^0.2.0"'
+    substituteInPlace pyproject.toml --replace 'setuptools = "^51.0.0"' 'setuptools = "^61.0.0"'
+  '';
+
+  meta = with lib; {
+    description = "The Swiss Army knife of vector graphics for pen plotters";
+    homepage = "https://github.com/abey79/vpype/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/applications/graphics/vsketch/default.nix b/pkgs/applications/graphics/vsketch/default.nix
new file mode 100644
index 000000000000..a5de74a79dc4
--- /dev/null
+++ b/pkgs/applications/graphics/vsketch/default.nix
@@ -0,0 +1,63 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+
+, poetry-core
+
+, colorama
+, cookiecutter
+, matplotlib
+, multiprocess
+, numpy
+, pnoise
+, pyside2
+, qasync
+, shapely
+, vpype
+, watchfiles
+
+, qt5
+}:
+
+buildPythonPackage rec {
+  pname = "vsketch";
+  version = "1.0.0-alpha.0";
+
+  src = fetchFromGitHub {
+    owner = "abey79";
+    repo = "vsketch";
+    rev = "0d937c851ac528bf182d0b71eb42ead525848c60";
+    sha256 = "sha256-J04/yRAIMuCt6z+FT+bkV+h8sz7igg/mMyVsMOEMJhE="; 
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  propagatedNativeBuildInputs = [
+    shapely numpy pyside2 qasync watchfiles
+  ];
+  propagatedBuildInputs = [
+    vpype pnoise 
+    colorama cookiecutter matplotlib multiprocess 
+
+    poetry-core
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml --replace 'vpype = {extras = ["all"], git = "https://github.com/abey79/vpype", rev = "6f28cef03ebae5d12420b9c14648bb3588c05e57"}' 'vpype = "^1.10.0"'
+    sed -i '/PySide2/d' pyproject.toml # no idea why there isnt a dist-info written...
+  '';
+
+  dontWrapQtApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "Plotter generative art environment";
+    homepage = "https://github.com/abey79/vsketch/";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [rrix];
+    license = with licenses; [ mit ];
+  };
+}
diff --git a/pkgs/development/python-modules/vpype/default.nix b/pkgs/development/python-modules/vpype/default.nix
deleted file mode 100644
index 31da726db2f3..000000000000
--- a/pkgs/development/python-modules/vpype/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-
-, asteval
-, cachetools
-, click
-, multiprocess
-, numpy
-, pnoise
-, scipy
-, setuptools
-, shapely
-, svgelements
-, svgwrite
-, tomli
-
-# gui dependencies
-, glcontext
-, matplotlib
-, moderngl
-, pillow
-, pyside2
-
-, poetry-core
-}:
-
-buildPythonPackage rec {
-  pname = "vpype";
-  version = "1.10.0";
-
-  src = fetchFromGitHub {
-    # https://github.com/abey79/vpype
-    owner = "abey79";
-    repo = "vpype";
-    rev = version;
-    sha256 = "sha256-eecLBUVH4TCqaMPNvoMB7E6VNTtBLeoEcDsFEliv1Ig=";
-  };
-
-  format = "pyproject";
-
-  propagatedBuildInputs = [
-    cachetools click multiprocess numpy pnoise shapely scipy setuptools
-    svgelements svgwrite tomli asteval
-
-    matplotlib glcontext moderngl pillow pyside2 
-
-    poetry-core
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace 'pnoise = "^0.1.0"' 'pnoise = "^0.2.0"'
-    substituteInPlace pyproject.toml --replace 'setuptools = "^51.0.0"' 'setuptools = "^61.0.0"'
-  '';
-
-  meta = with lib; {
-    description = "The Swiss Army knife of vector graphics for pen plotters";
-    homepage = "https://github.com/abey79/vpype/";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [rrix];
-    license = with licenses; [ mit ];
-  };
-}
diff --git a/pkgs/development/python-modules/vsketch/default.nix b/pkgs/development/python-modules/vsketch/default.nix
deleted file mode 100644
index a5de74a79dc4..000000000000
--- a/pkgs/development/python-modules/vsketch/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-
-, poetry-core
-
-, colorama
-, cookiecutter
-, matplotlib
-, multiprocess
-, numpy
-, pnoise
-, pyside2
-, qasync
-, shapely
-, vpype
-, watchfiles
-
-, qt5
-}:
-
-buildPythonPackage rec {
-  pname = "vsketch";
-  version = "1.0.0-alpha.0";
-
-  src = fetchFromGitHub {
-    owner = "abey79";
-    repo = "vsketch";
-    rev = "0d937c851ac528bf182d0b71eb42ead525848c60";
-    sha256 = "sha256-J04/yRAIMuCt6z+FT+bkV+h8sz7igg/mMyVsMOEMJhE="; 
-  };
-
-  format = "pyproject";
-
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-  propagatedNativeBuildInputs = [
-    shapely numpy pyside2 qasync watchfiles
-  ];
-  propagatedBuildInputs = [
-    vpype pnoise 
-    colorama cookiecutter matplotlib multiprocess 
-
-    poetry-core
-  ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace 'vpype = {extras = ["all"], git = "https://github.com/abey79/vpype", rev = "6f28cef03ebae5d12420b9c14648bb3588c05e57"}' 'vpype = "^1.10.0"'
-    sed -i '/PySide2/d' pyproject.toml # no idea why there isnt a dist-info written...
-  '';
-
-  dontWrapQtApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "Plotter generative art environment";
-    homepage = "https://github.com/abey79/vsketch/";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [rrix];
-    license = with licenses; [ mit ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6769af2bda3..32180a4d2713 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11101,11 +11101,11 @@ in {
 
   vpk = callPackage ../development/python-modules/vpk { };
 
-  vpype = callPackage ../development/python-modules/vpype { };
+  vpype = callPackage ../applications/graphics/vpype { };
 
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
-  vsketch = callPackage ../development/python-modules/vsketch { };
+  vsketch = callPackage ../applications/graphics/vsketch { };
 
   vsts = callPackage ../development/python-modules/vsts { };
 

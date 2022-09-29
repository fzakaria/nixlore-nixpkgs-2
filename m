From: "James Brock" <jamesbrock@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wxPython: Add 4.2.0
Date: Thu, 29 Sep 2022 03:11:44 +0000
Message-ID: <193452.patch.1fa2f2dd0244@nixpkgs.nixlore.dev>
In-Reply-To: <193452@nixpkgs.nixlore.dev>
References: <193452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193452/commits/1fa2f2dd0244147fb46f51edcd55b7ffdde3351d
X-GitHub-Login: jamesdbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add wxPython v4.2.0
Disable wxPython v4.1.1 for Python v3.10, because https://github.com/wxWidgets/Phoenix/issues/2016
---
 .../python-modules/wxPython/4.1.nix           |   5 +-
 .../python-modules/wxPython/4.2.nix           | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   6 +
 3 files changed, 116 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/wxPython/4.2.nix

diff --git a/pkgs/development/python-modules/wxPython/4.1.nix b/pkgs/development/python-modules/wxPython/4.1.nix
index 94fb10f113b3..9281ab44db0b 100644
--- a/pkgs/development/python-modules/wxPython/4.1.nix
+++ b/pkgs/development/python-modules/wxPython/4.1.nix
@@ -6,6 +6,7 @@
 , pkg-config
 , python
 , isPy27
+, isPy310
 , doxygen
 , cairo
 , ncurses
@@ -32,7 +33,9 @@ in
 buildPythonPackage rec {
   pname = "wxPython";
   version = "4.1.1";
-  disabled = isPy27;
+  # wxPython v4.1 doesn't work with Python v3.10
+  # https://github.com/wxWidgets/Phoenix/issues/2016
+  disabled = isPy27 || isPy310;
 
   src = fetchPypi {
     inherit pname version;
diff --git a/pkgs/development/python-modules/wxPython/4.2.nix b/pkgs/development/python-modules/wxPython/4.2.nix
new file mode 100644
index 000000000000..22e0607a9b01
--- /dev/null
+++ b/pkgs/development/python-modules/wxPython/4.2.nix
@@ -0,0 +1,106 @@
+{ lib
+, stdenv
+, fetchPypi
+, buildPythonPackage
+, which
+, pkg-config
+, python
+, isPy27
+, doxygen
+, cairo
+, ncurses
+, pango
+, wxGTK
+, pillow
+, numpy
+, attrdict
+, sip
+, libXinerama
+, libSM
+, libXxf86vm
+, libXtst
+, libGLU
+, libGL
+, xorgproto
+, gst_all_1
+, libglvnd
+, mesa
+, webkitgtk
+, autoPatchelfHook
+}:
+let
+  dynamic-linker = stdenv.cc.bintools.dynamicLinker;
+in
+buildPythonPackage rec {
+  pname = "wxPython";
+  version = "4.2.0";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "663cebc4509d7e5d113518865fe274f77f95434c5d57bc386ed58d65ceed86c7";
+  };
+
+  # https://github.com/NixOS/nixpkgs/issues/75759
+  # https://github.com/wxWidgets/Phoenix/issues/1316
+  doCheck = false;
+
+  nativeBuildInputs = [
+    which
+    doxygen
+    wxGTK.gtk
+    pkg-config
+  ] ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
+    sip
+  ];
+
+  buildInputs = [
+    wxGTK.gtk
+    ncurses
+  ] ++ lib.optionals stdenv.isLinux [
+    libXinerama
+    libSM
+    libXxf86vm
+    libXtst
+    xorgproto
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    libGLU
+    libGL
+    libglvnd
+    mesa
+    webkitgtk
+  ];
+
+  propagatedBuildInputs = [ pillow numpy attrdict ];
+
+  DOXYGEN = "${doxygen}/bin/doxygen";
+
+  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
+    substituteInPlace wx/lib/wxcairo/wx_pycairo.py \
+      --replace '_dlls = dict()' '_dlls = {k: ctypes.CDLL(v) for k, v in [
+        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-3.0.so"),
+        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
+        ("cairoLib = None", "cairoLib = ctypes.CDLL('${cairo}/lib/libcairo.so')"),
+        ("appsvc",     None)
+      ]}'
+  '';
+
+  buildPhase = ''
+    ${python.interpreter} build.py -v build_wx dox etg --nodoc sip build_py
+  '';
+
+  installPhase = ''
+    ${python.interpreter} setup.py install --skip-build --prefix=$out
+    wrapPythonPrograms
+  '';
+
+  meta = with lib; {
+    broken = stdenv.isDarwin;
+    description = "Cross platform GUI toolkit for Python, Phoenix version";
+    homepage = "http://wxpython.org/";
+    license = licenses.wxWindows;
+    maintainers = with maintainers; [ tfmoraes ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ca0cbd3a3c6..1d88260146bd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11868,6 +11868,12 @@ in {
     };
   };
 
+  wxPython_4_2 = callPackage ../development/python-modules/wxPython/4.2.nix {
+    wxGTK = pkgs.wxGTK31.override {
+      withGtk2 = false;
+      withWebKit = true;
+    };
+  };
   x11_hash = callPackage ../development/python-modules/x11_hash { };
 
   x256 = callPackage ../development/python-modules/x256 { };

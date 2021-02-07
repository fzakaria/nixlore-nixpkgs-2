From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fltk: build with cmake
Date: Sun, 07 Feb 2021 15:31:56 +0000
Message-ID: <112307.patch.4847165a2d12@nixpkgs.nixlore.dev>
In-Reply-To: <112307@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307/commits/4847165a2d128eb4e3a8331ae4f58261077084b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- combine into one generic expression
- change license to lgpl2
---
 pkgs/development/libraries/fltk/1.3.nix     | 11 ++++
 pkgs/development/libraries/fltk/1.4.nix     | 44 +-------------
 pkgs/development/libraries/fltk/default.nix | 46 ---------------
 pkgs/development/libraries/fltk/generic.nix | 64 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             | 10 +---
 5 files changed, 81 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/development/libraries/fltk/1.3.nix
 delete mode 100644 pkgs/development/libraries/fltk/default.nix
 create mode 100644 pkgs/development/libraries/fltk/generic.nix

diff --git a/pkgs/development/libraries/fltk/1.3.nix b/pkgs/development/libraries/fltk/1.3.nix
new file mode 100644
index 000000000000..4f63446508ca
--- /dev/null
+++ b/pkgs/development/libraries/fltk/1.3.nix
@@ -0,0 +1,11 @@
+{ callPackage
+, fetchurl
+}:
+
+callPackage ./generic.nix rec {
+  version = "1.3.5";
+  src = fetchurl {
+    url = "https://www.fltk.org/pub/fltk/${version}/fltk-${version}-source.tar.gz";
+    sha256 = "00jp24z1818k9n6nn6lx7qflqf2k13g4kxr0p8v1d37kanhb4ac7";
+  };
+}
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 2db0aea3ecf8..e91577053945 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -1,49 +1,11 @@
-{ lib, stdenv, fetchurl, pkg-config, xlibsWrapper, xorgproto, libXi
-, freeglut, libGLU, libGL, libjpeg, zlib, libXft, libpng
-, libtiff, freetype, Cocoa, AGL, GLUT
+{ callPackage
+, fetchurl
 }:
 
-let
+callPackage ./generic.nix rec {
   version = "1.4.x-r13121";
-in
-
-stdenv.mkDerivation {
-  pname = "fltk";
-  inherit version;
-
   src = fetchurl {
     url = "https://www.fltk.org/pub/fltk/snapshots/fltk-${version}.tar.gz";
     sha256 = "1v8wxvxcbk99i82x2v5fpqg5vj8n7g8a38g30ry7nzcjn5sf3r63";
   };
-
-  patches = lib.optionals stdenv.isDarwin [ ./nsosv.patch ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libGLU libGL libjpeg zlib libpng libXft ]
-    ++ lib.optional stdenv.isDarwin [ AGL Cocoa GLUT ];
-
-  propagatedBuildInputs = [ xorgproto ]
-    ++ (if stdenv.isDarwin
-        then [ freetype libtiff ]
-        else [ xlibsWrapper libXi freeglut ]);
-
-  configureFlags = [
-    "--enable-gl"
-    "--enable-largefile"
-    "--enable-shared"
-    "--enable-threads"
-    "--enable-xft"
-  ];
-
-  preConfigure = "make clean";
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "A C++ cross-platform lightweight GUI library";
-    homepage = "https://www.fltk.org";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.gpl2;
-  };
-
 }
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
deleted file mode 100644
index 5cbd993fc646..000000000000
--- a/pkgs/development/libraries/fltk/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config, xlibsWrapper, xorgproto, libXi
-, freeglut, libGL, libGLU, libjpeg, zlib, libXft, libpng
-, libtiff, freetype, Cocoa, AGL, GLUT
-}:
-
-let
-  version = "1.3.5";
-in
-
-stdenv.mkDerivation {
-  pname = "fltk";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://www.fltk.org/pub/fltk/${version}/fltk-${version}-source.tar.gz";
-    sha256 = "00jp24z1818k9n6nn6lx7qflqf2k13g4kxr0p8v1d37kanhb4ac7";
-  };
-
-  patches = lib.optionals stdenv.isDarwin [ ./nsosv.patch ];
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libGLU libGL libjpeg zlib libpng libXft ]
-    ++ lib.optional stdenv.isDarwin [ AGL Cocoa GLUT ];
-
-  propagatedBuildInputs = [ xorgproto ]
-    ++ (if stdenv.isDarwin
-        then [ freetype libtiff ]
-        else [ xlibsWrapper libXi freeglut ]);
-
-  configureFlags = [
-    "--enable-gl"
-    "--enable-largefile"
-    "--enable-shared"
-    "--enable-threads"
-    "--enable-xft"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "A C++ cross-platform lightweight GUI library";
-    homepage = "https://www.fltk.org";
-    platforms = platforms.linux ++ platforms.darwin;
-    license = licenses.gpl2;
-  };
-}
diff --git a/pkgs/development/libraries/fltk/generic.nix b/pkgs/development/libraries/fltk/generic.nix
new file mode 100644
index 000000000000..8be57fc32c53
--- /dev/null
+++ b/pkgs/development/libraries/fltk/generic.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, cmake
+, darwin
+, freeglut
+, freetype
+, libGL
+, libGLU
+, libjpeg
+, libpng
+, libtiff
+, libXft
+, libXi
+, xlibsWrapper
+, xorgproto
+, zlib
+
+, version
+, src
+}:
+
+stdenv.mkDerivation {
+  pname = "fltk";
+  inherit version src;
+
+  patches = lib.optionals stdenv.isDarwin [ ./nsosv.patch ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    libGL
+    libGLU
+    libjpeg
+    libpng
+    libXft
+    zlib
+  ] ++ lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    AGL
+    Cocoa
+    GLUT
+  ]);
+
+  propagatedBuildInputs = [
+    xorgproto
+  ] ++ lib.optional stdenv.isDarwin [
+    freetype
+    libtiff
+  ] ++ lib.optional (!stdenv.isDarwin) [
+    freeglut
+    libXi
+    xlibsWrapper
+  ];
+
+  cmakeFlags = [
+    "-DOPTION_BUILD_SHARED_LIBS=1"
+    "-DOpenGL_GL_PREFERENCE=GLVND"
+  ];
+
+  meta = with lib; {
+    description = "A C++ cross-platform lightweight GUI library";
+    homepage = "https://www.fltk.org";
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.lgpl2Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fd4f37b55cc..b05b52abd49f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13854,13 +13854,9 @@ in
 
   flite = callPackage ../development/libraries/flite { };
 
-  fltk13 = callPackage ../development/libraries/fltk {
-    inherit (darwin.apple_sdk.frameworks) Cocoa AGL GLUT;
-  };
-  fltk14 = callPackage ../development/libraries/fltk/1.4.nix {
-    inherit (darwin.apple_sdk.frameworks) Cocoa AGL GLUT;
-  };
-  fltk = res.fltk13;
+  fltk13 = callPackage ../development/libraries/fltk/1.3.nix { };
+  fltk14 = callPackage ../development/libraries/fltk/1.4.nix { };
+  fltk = fltk13;
 
   flyway = callPackage ../development/tools/flyway { };
 

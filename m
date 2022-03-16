From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 16 Mar 2022 20:20:02 +0000
Message-ID: <164489.patch.a40cec12547f@nixpkgs.nixlore.dev>
In-Reply-To: <164489@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489/commits/a40cec12547faed4a0cd6010dd24c2c5a7ea3ecf
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/glslviewer/default.nix | 70 ++++++++-----------
 1 file changed, 29 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
index 3f83e1fcb02f..f54e9563ef0c 100644
--- a/pkgs/development/tools/glslviewer/default.nix
+++ b/pkgs/development/tools/glslviewer/default.nix
@@ -1,53 +1,41 @@
-{ lib, stdenv, fetchFromGitHub, glfw, pkg-config, libXrandr, libXdamage
-, libXext, libXrender, libXinerama, libXcursor, libXxf86vm, libXi
-, libX11, libGLU, python3Packages, ensureNewerSourcesForZipFilesHook
-, Cocoa
+{
+    withFFMPG ? true,
+    stdenv, cmake, ninja, lib, fetchFromGitHub,
+    libX11, libXrandr, libXinerama, libXcursor, libXi, libXext, libGLU, ffmpeg,
+    Cocoa
 }:
 
 stdenv.mkDerivation rec {
   pname = "glslviewer";
-  version = "1.6.8";
-
+  version = "2.0.4";
   src = fetchFromGitHub {
-    owner = "patriciogonzalezvivo";
-    repo = "glslViewer";
-    rev = version;
-    sha256 = "0v7x93b61ama0gmzlx1zc56jgi7bvzsfvbkfl82xzwf2h5g1zni7";
+      owner = "patriciogonzalezvivo";
+      repo = "glslViewer";
+      fetchSubmodules = true;
+      rev = version;
+      sha256 = "sha256-Jrj8WlKrkPpmME50oVcZLQZs0bqbODAYibLJGPF7ock=";
   };
-
-  nativeBuildInputs = [ pkg-config ensureNewerSourcesForZipFilesHook python3Packages.six ];
+  nativeBuildInputs = [cmake ninja];
   buildInputs = [
-    glfw libGLU glfw libXrandr libXdamage
-    libXext libXrender libXinerama libXcursor libXxf86vm
-    libXi libX11
-  ] ++ (with python3Packages; [ python setuptools wrapPython ])
-    ++ lib.optional stdenv.isDarwin Cocoa;
-  pythonPath = with python3Packages; [ pyyaml requests ];
-
-  # Makefile has /usr/local/bin hard-coded for 'make install'
-  preConfigure = ''
-    substituteInPlace Makefile \
-        --replace '/usr/local' "$out" \
-        --replace '/usr/bin/clang++' 'clang++'
-    substituteInPlace Makefile \
-        --replace 'python setup.py install' "python setup.py install --prefix=$out"
-    2to3 -w bin/*
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin $(toPythonPath "$out")
-    export PYTHONPATH=$PYTHONPATH:$(toPythonPath "$out")
-  '';
+      libX11
+      libXrandr
+      libXinerama
+      libXcursor
+      libXi
+      libXext
+      libGLU
+  ] ++ lib.optional withFFMPG ffmpeg ++ lib.optional stdenv.isDarwin Cocoa;
 
-  postInstall = ''
-    wrapPythonPrograms
-  '';
+  cmakeFlags = [
+      "-DCMAKE_BUILD_TYPE='Release'"
+      "-GNinja"
+  ];
 
   meta = with lib; {
-    description = "Live GLSL coding renderer";
-    homepage = "http://patriciogonzalezvivo.com/2015/glslViewer/";
-    license = licenses.bsd3;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = [ maintainers.hodapp ];
+      description = "Live GLSL coding renderer";
+      homepage = "http://patriciogonzalezvivo.com/2015/glslViewer/";
+      license = licenses.bsd3;
+      platforms = platforms.linux ++ platforms.darwin;
+      maintainers = [ maintainers.hodapp ];
   };
 }

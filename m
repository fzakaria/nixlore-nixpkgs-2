From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.napari: adjust inputs
Date: Sun, 21 Aug 2022 15:03:40 +0000
Message-ID: <187755.patch.b29a6d38c0f5@nixpkgs.nixlore.dev>
In-Reply-To: <187755@nixpkgs.nixlore.dev>
References: <187755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187755/commits/b29a6d38c0f54b6aa10964295170a66e30976964
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari/default.nix         | 94 +++++++++++--------
 1 file changed, 57 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/napari/default.nix b/pkgs/development/python-modules/napari/default.nix
index a55d45bccce9..4e4fffa53063 100644
--- a/pkgs/development/python-modules/napari/default.nix
+++ b/pkgs/development/python-modules/napari/default.nix
@@ -1,42 +1,50 @@
 { lib
 , mkDerivationWith
+, appdirs
 , buildPythonPackage
-, fetchFromGitHub
-, setuptools-scm
-, superqt
-, typing-extensions
-, tifffile
-, napari-npe2
-, pint
-, pyyaml
-, numpydoc
+, cachey
 , dask
-, magicgui
 , docstring-parser
-, appdirs
+, fetchFromGitHub
 , imageio
-, pyopengl
-, cachey
+, jsonschema
+, magicgui
+, napari-console
+, napari-npe2
 , napari-svg
+, numpydoc
+, pint
 , psutil
-, napari-console
-, wrapt
 , pydantic
-, tqdm
-, jsonschema
+, pyopengl
+, pillow
+, pythonOlder
+, pyyaml
+, scikitimage
 , scipy
+, setuptools-scm
+, superqt
+, tifffile
+, toolz
+, tqdm
+, typing-extensions
+, vispy
 , wrapQtAppsHook
-}: mkDerivationWith buildPythonPackage rec {
+, wrapt
+}:
+
+mkDerivationWith buildPythonPackage rec {
   pname = "napari";
   version = "0.4.16";
-
   format = "pyproject";
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "napari";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-Fx3DoTIb2ev5wMP/gmprPIoxeF2f+Cbac6pnWB/zTTw=";
+    hash = "sha256-Fx3DoTIb2ev5wMP/gmprPIoxeF2f+Cbac6pnWB/zTTw=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
@@ -45,38 +53,50 @@
     setuptools-scm
     wrapQtAppsHook
   ];
+
   propagatedBuildInputs = [
-    napari-npe2
+    appdirs
     cachey
-    napari-svg
-    napari-console
-    superqt
-    magicgui
-    typing-extensions
-    tifffile
-    pint
-    pyyaml
-    numpydoc
-    dask
+    dask.optional-dependencies.array
     docstring-parser
-    appdirs
     imageio
-    pyopengl
+    jsonschema
+    magicgui
+    napari-console
+    napari-npe2
+    napari-svg
+    numpydoc
+    pint
+    pillow
     psutil
-    wrapt
     pydantic
-    tqdm
-    jsonschema
+    pyopengl
+    pyyaml
+    scikitimage
     scipy
+    superqt
+    tifffile
+    toolz
+    tqdm
+    typing-extensions
+    vispy
+    wrapt
   ];
 
+  postPatch = ''
+    substituteInPlace setup.cfg \
+      --replace "scikit-image>=0.19.1" "scikit-image" \
+      --replace "vispy>=0.10.0,<0.11" "vispy"
+  '';
+
   dontUseSetuptoolsCheck = true;
+
   postFixup = ''
     wrapQtApp $out/bin/napari
   '';
 
   meta = with lib; {
-    description = "A fast, interactive, multi-dimensional image viewer for python";
+    description = "A fast, interactive, multi-dimensional image viewer";
     homepage = "https://github.com/napari/napari";
     license = licenses.bsd3;
     maintainers = with maintainers; [ SomeoneSerge ];

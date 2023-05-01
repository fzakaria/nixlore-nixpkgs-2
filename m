From: "Dan Callaghan" <djc@djc.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python311Packages.skia-python: init at 87.5
Date: Mon, 01 May 2023 12:42:43 +0000
Message-ID: <229279.patch.b1fe1b47603e@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279/commits/b1fe1b47603e191c80a961349b4a0ab2270d7045
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-pybind11-is-not-required-at-runtime.patch |  24 ++++
 .../python-modules/skia-python/default.nix    | 131 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 157 insertions(+)
 create mode 100644 pkgs/development/python-modules/skia-python/0001-pybind11-is-not-required-at-runtime.patch
 create mode 100644 pkgs/development/python-modules/skia-python/default.nix

diff --git a/pkgs/development/python-modules/skia-python/0001-pybind11-is-not-required-at-runtime.patch b/pkgs/development/python-modules/skia-python/0001-pybind11-is-not-required-at-runtime.patch
new file mode 100644
index 000000000000..158f9c621ea6
--- /dev/null
+++ b/pkgs/development/python-modules/skia-python/0001-pybind11-is-not-required-at-runtime.patch
@@ -0,0 +1,24 @@
+From e2799dcc468b7fea5179983d34b002a441e679cc Mon Sep 17 00:00:00 2001
+From: Dan Callaghan <djc@djc.id.au>
+Date: Sun, 7 May 2023 15:30:39 +1000
+Subject: [PATCH] pybind11 is not required at runtime
+
+---
+ setup.py | 1 -
+ 1 file changed, 1 deletion(-)
+
+diff --git a/setup.py b/setup.py
+index d5108f1c..1e6b92ea 100644
+--- a/setup.py
++++ b/setup.py
+@@ -189,7 +189,6 @@ def build_extensions(self):
+     ext_modules=[extension],
+     install_requires=[
+         'numpy',
+-        'pybind11>=2.6'
+     ],
+     setup_requires=['pybind11>=2.6'],
+     cmdclass={'build_ext': BuildExt},
+-- 
+2.38.4
+
diff --git a/pkgs/development/python-modules/skia-python/default.nix b/pkgs/development/python-modules/skia-python/default.nix
new file mode 100644
index 000000000000..2690c35f6da7
--- /dev/null
+++ b/pkgs/development/python-modules/skia-python/default.nix
@@ -0,0 +1,131 @@
+{ lib
+, buildPythonPackage
+, callPackage
+, fetchFromGitHub
+, writeText
+, dejavu_fonts
+, fontconfig
+, numpy
+, pillow
+, pybind11
+, pytestCheckHook
+, skia_m87
+}:
+
+let
+  skia = skia_m87.overrideAttrs (oldAttrs: {
+    gnFlags = oldAttrs.gnFlags ++ [
+      "extra_cflags_cc=[\"-frtti\"]"
+      "extra_ldflags=[\"-lrt\"]"
+    ];
+    ninjaFlags = oldAttrs.ninjaFlags ++ [
+      "experimental_svg_model"
+    ];
+    postInstall = ''
+      cp -r --parents -t $out/ \
+        experimental/svg/model/SkSVGAttribute.h \
+        experimental/svg/model/SkSVGDOM.h \
+        experimental/svg/model/SkSVGIDMapper.h \
+        experimental/svg/model/SkSVGNode.h \
+        experimental/svg/model/SkSVGTypes.h \
+        src/core/SkTLazy.h \
+        out/Release/obj/experimental/svg/model/*.o
+    '';
+  });
+in
+buildPythonPackage rec {
+  pname = "skia-python";
+  version = "87.5";
+
+  # PyPI only has bdists, no source. Fetch from GitHub instead.
+  src = fetchFromGitHub {
+    owner = "kyamagu";
+    repo = "skia-python";
+    rev = "v${version}";
+    hash = "sha256-PGlhcte5+q+dEAW3FMdLM7UeI/OwUGIDgiDjkxONRQI=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    skia
+  ];
+  nativeBuildInputs = [
+    pybind11
+  ];
+  nativeCheckInputs = [
+    pillow
+    pytestCheckHook
+  ];
+
+  patches = [
+    # Upstream declares pybind11 as a runtime requirement, but it's actually
+    # only used at build time. Remove it from setup.py install_requires so that
+    # we don't have to propagate the dependency needlessly.
+    ./0001-pybind11-is-not-required-at-runtime.patch
+  ];
+
+  postPatch = ''
+    # These are libskia.a's dynamic dependencies, but it has no way of telling
+    # us which libs we need to link so we have to just hardcode the list here.
+    substituteInPlace setup.py \
+      --replace "libraries=LIBRARIES" \
+                "libraries=LIBRARIES + ['icuuc', 'jpeg', 'png', 'webp', 'webpdemux', 'webpmux']"
+  '';
+
+  SKIA_PATH = skia;
+
+  # The tests try to load a font named "monospace". This is just a minimal
+  # fonts.conf to make that possible.
+  fontsConfForTests = writeText "skia-python-tests-fonts.conf" ''
+    <?xml version='1.0'?>
+    <!DOCTYPE fontconfig SYSTEM 'urn:fontconfig:fonts.dtd'>
+    <fontconfig>
+      <include>${fontconfig.out}/etc/fonts/conf.d</include>
+      <dir>${dejavu_fonts}</dir>
+    </fontconfig>
+  '';
+
+  preCheck = ''
+    export FONTCONFIG_FILE=${fontsConfForTests}
+
+    # Some tests want to grab test data from the resources subdirectory of the
+    # skia submodule, which we don't have. Symlink it into place.
+    ln -s ${skia.src}/resources skia/resources
+  '';
+
+  passthru.skia = skia;
+  passthru.tests.notebooks = callPackage (
+    { stdenvNoCC, execnb, skia-python }:
+    stdenvNoCC.mkDerivation {
+      name = "${pname}-test-notebooks";
+      meta.timeout = 10;
+      buildInputs = [ skia-python ];
+      FONTCONFIG_FILE = fontsConfForTests;
+      buildCommand = ''
+        mkdir -p $out
+        notebooks=(
+          # Canvas-Creation.ipynb has a cell which tries to use glfw to show an
+          # OpenGL window, so we can't run it here.
+          #CanvasCreation.ipynb
+          Canvas-Overview.ipynb
+          #Drawing-Texts.ipynb  # Segfaults. TODO find the crash
+          #Paint-Overview.ipynb  # skia.Image.DecodeToRaster missing
+          Path-Overview.ipynb
+          #Python-Image-IO.ipynb  # Hardcoded reference to ../skia/resources
+          Showcase.ipynb
+        )
+        for notebook in "''${notebooks[@]}" ; do
+          echo "Executing $notebook"
+          ${execnb}/bin/exec_nb --dest $out/$notebook --exc_stop ${src}/notebooks/$notebook
+        done
+      '';
+    }) { };
+
+  meta = with lib; {
+    description = "Python bindings to the Skia graphics library";
+    homepage = "https://github.com/kyamagu/skia-python";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ danc86 ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c315cf14d374..d2fe3789ee7e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4176,6 +4176,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) ApplicationServices OpenGL;
   };
 
+  skia-python = callPackage ../development/python-modules/skia-python { };
+
   oelint-parser = callPackage ../development/python-modules/oelint-parser { };
 
   openllm = callPackage ../development/python-modules/openllm {

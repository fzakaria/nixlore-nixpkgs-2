From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] pythonPackages.qscintilla-qt5: fix darwin linking
Date: Mon, 13 Dec 2021 20:44:15 +0000
Message-ID: <150595.patch.b83d9bd7050f@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595/commits/b83d9bd7050f54170d6a537db200cfd7f46acee8
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qscintilla-qt5/default.nix | 43 ++++---------------
 1 file changed, 9 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
index 3ccb9a22d370..afc684b3b0e8 100644
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt5/default.nix
@@ -17,31 +17,18 @@ in buildPythonPackage rec {
 
   disabled = !isPy3k;
 
-  nativeBuildInputs = [ sip qmake pyqt-builder ];
-  buildInputs = [ qtbase qscintilla ];
+  nativeBuildInputs = [ sip qmake pyqt-builder qscintilla ];
+  buildInputs = [ qtbase ];
   propagatedBuildInputs = [ pyqt5 ] ++ lib.optional (stdenv.isDarwin) qtmacextras;
 
   dontWrapQtApps = true;
 
-  # postPatch = ''
-  #   substituteInPlace Python/configure.py \
-  #     --replace \
-  #     "target_config.py_module_dir" \
-  #     "'$out/${python.sitePackages}'"
-  # '';
-  #
-
-  qsciFeaturesDir = qscintilla + "/mkspecs/features";
-  qsciIncludeDir = qscintilla + "/include";
-  qsciLibraryDir = qscintilla + "/lib";
-  sipIncludeDirs = pyqt5 + "/" + python.sitePackages + "/PyQt5/bindings";
-  apiDir = qscintilla + "/share";
-
   postPatch = ''
     cd Python
     cp pyproject-qt5.toml pyproject.toml
     echo '[tool.sip.project]' >> pyproject.toml
-    echo 'sip-include-dirs = [ "${sipIncludeDirs}"]' >> pyproject.toml
+    echo 'sip-include-dirs = [ "${pyqt5}/${python.sitePackages}/PyQt5/bindings"]' \
+       >> pyproject.toml
   '' + lib.optionalString stdenv.isDarwin ''
     substituteInPlace project.py \
       --replace \
@@ -56,24 +43,12 @@ in buildPythonPackage rec {
   '';
 
   dontConfigure = true;
-    # substituteInPlace configure.py \
-    #   --replace "qmake = {'CONFIG': 'qscintilla2'}" "qmake = {'CONFIG': 'qscintilla2', 'QT': 'widgets printsupport'}"
-    # ${python.executable} ./configure.py \
-    #   --pyqt=PyQt5 \
-    #   --destdir=$out/${python.sitePackages}/PyQt5 \
-    #   --stubsdir=$out/${python.sitePackages}/PyQt5 \
-    #   --apidir=$out/api/${python.libPrefix} \
-    #   --qsci-incdir=${qscintilla}/include \
-    #   --qsci-featuresdir=${qscintilla}/mkspecs/features \
-    #   --qsci-libdir=${qscintilla}/lib \
-    #   --pyqt-sipdir=${pyqt5}/${python.sitePackages}/PyQt5/bindings \
-    #   --qsci-sipdir=$out/share/sip/PyQt5 \
-    #   --sip-incdir=${sip}/include
-    #
-
-  build = "sip-install --qsci-features-dir ${qsciFeaturesDir} --qsci-include-dir ${qsciIncludeDir} \
-           --qsci-library-dir ${qsciLibraryDir} --api-dir ${apiDir}";
 
+  build = ''
+    sip-install --qsci-features-dir ${qscintilla}/mkspecs/features \
+    --qsci-include-dir ${qscintilla}/include \
+    --qsci-library-dir ${qscintilla}/lib --api-dir ${qscintilla}/share";
+  '';
   postInstall = ''
     # Needed by pythonImportsCheck to find the module
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"

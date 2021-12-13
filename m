From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] pythonPackages.qscintilla-qt5: fix darwin make
Date: Mon, 13 Dec 2021 20:44:14 +0000
Message-ID: <150595.patch.c39ac2972404@nixpkgs.nixlore.dev>
In-Reply-To: <150595@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595/commits/c39ac297240440bb863ff2148b8f28bdc6819c6f
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qscintilla-qt5/default.nix  | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
index b3fb0644824e..3ccb9a22d370 100644
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt5/default.nix
@@ -19,7 +19,7 @@ in buildPythonPackage rec {
 
   nativeBuildInputs = [ sip qmake pyqt-builder ];
   buildInputs = [ qtbase qscintilla ];
-  propagatedBuildInputs = [ pyqt5 pyqt5 ] ++ lib.optional (stdenv.isDarwin) qtmacextras;
+  propagatedBuildInputs = [ pyqt5 ] ++ lib.optional (stdenv.isDarwin) qtmacextras;
 
   dontWrapQtApps = true;
 
@@ -41,7 +41,18 @@ in buildPythonPackage rec {
     cd Python
     cp pyproject-qt5.toml pyproject.toml
     echo '[tool.sip.project]' >> pyproject.toml
-    echo 'sip-include-dirs = [ "${sipIncludeDirs}" ]' >> pyproject.toml
+    echo 'sip-include-dirs = [ "${sipIncludeDirs}"]' >> pyproject.toml
+  '' + lib.optionalString stdenv.isDarwin ''
+    substituteInPlace project.py \
+      --replace \
+      "if self.project.qsci_external_lib:
+                if self.qsci_features_dir is not None:" \
+      "if self.project.qsci_external_lib:
+                self.builder_settings.append('QT += widgets')
+
+                self.builder_settings.append('QT += printsupport')
+
+                if self.qsci_features_dir is not None:"
   '';
 
   dontConfigure = true;
@@ -61,8 +72,7 @@ in buildPythonPackage rec {
     #
 
   build = "sip-install --qsci-features-dir ${qsciFeaturesDir} --qsci-include-dir ${qsciIncludeDir} \
-           --qsci-library-dir ${qsciLibraryDir} --api-dir ${apiDir}" + lib.optionalString stdenv.isDarwin
-           " --qmake-setting 'QT += widgets'";
+           --qsci-library-dir ${qsciLibraryDir} --api-dir ${apiDir}";
 
   postInstall = ''
     # Needed by pythonImportsCheck to find the module

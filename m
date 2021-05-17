From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] pythonPackages.qscintilla-qt5: add pythonImportsCheck and disable Python 2 support
Date: Mon, 17 May 2021 15:36:06 +0000
Message-ID: <123378.patch.d6e728efc21a@nixpkgs.nixlore.dev>
In-Reply-To: <123378@nixpkgs.nixlore.dev>
References: <123378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123378/commits/d6e728efc21a8658353d87542957a8b1a1caf05a
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qscintilla-qt5/default.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
index e8e362303470..e188314d7fc9 100644
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt5/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage rec {
   src = qscintilla.src;
   format = "other";
 
+  disabled = !isPy3k;
+
   nativeBuildInputs = [ sip_4 qtbase ];
   buildInputs = [ qscintilla ];
   propagatedBuildInputs = [ pyqt5 ];
@@ -23,11 +25,6 @@ buildPythonPackage rec {
       "'$out/${python.sitePackages}'"
   '';
 
-  pyqt5_sip_dir = if isPy3k then
-    "${pyqt5}/${python.sitePackages}/PyQt5/bindings"
-  else
-    "${pyqt5}/share/sip/PyQt5";
-
   preConfigure = ''
     # configure.py will look for this folder
     mkdir -p $out/share/sip/PyQt5
@@ -43,11 +40,21 @@ buildPythonPackage rec {
       --qsci-incdir=${qscintilla}/include \
       --qsci-featuresdir=${qscintilla}/mkspecs/features \
       --qsci-libdir=${qscintilla}/lib \
-      --pyqt-sipdir=${pyqt5_sip_dir} \
+      --pyqt-sipdir=${pyqt5}/${python.sitePackages}/PyQt5/bindings \
       --qsci-sipdir=$out/share/sip/PyQt5 \
       --sip-incdir=${sip_4}/include
   '';
 
+  postInstall = ''
+    # Needed by pythonImportsCheck to find the module
+    export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
+  '';
+
+  # Checked using pythonImportsCheck
+  doCheck = false;
+
+  pythonImportsCheck = [ "PyQt5.Qsci" ];
+
   meta = with lib; {
     description = "A Python binding to QScintilla, Qt based text editing control";
     license = licenses.lgpl21Plus;

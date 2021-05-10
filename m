From: =?utf-8?q?Cyryl_P=C5=82otnicki?= <cyplo@cyplo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mindforger: remove use of deprecated QtWebFrame
Date: Mon, 10 May 2021 18:18:14 +0000
Message-ID: <122476.patch.a5f462e79169@nixpkgs.nixlore.dev>
In-Reply-To: <122476@nixpkgs.nixlore.dev>
References: <122476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122476/commits/a5f462e79169777a0706312214f473984f7b5648
X-GitHub-Login: cyplo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed references to QtWebKit and migrated to QtWebEngine.

Co-authored-by: Dmitry Kalinkin <dmitry.kalinkin@gmail.com>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../editors/mindforger/build.patch            | 42 -------------------
 .../editors/mindforger/default.nix            | 27 +++++++++---
 .../editors/mindforger/paths.patch            | 42 +++++++++++++++++++
 3 files changed, 64 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/editors/mindforger/build.patch
 create mode 100644 pkgs/applications/editors/mindforger/paths.patch

diff --git a/pkgs/applications/editors/mindforger/build.patch b/pkgs/applications/editors/mindforger/build.patch
deleted file mode 100644
index e9b9244f8dbd..000000000000
--- a/pkgs/applications/editors/mindforger/build.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/app/app.pro b/app/app.pro
-index 29f9d9e..15fd2ff 100644
---- a/app/app.pro
-+++ b/app/app.pro
-@@ -370,7 +370,7 @@ RESOURCES += \
- # See http://doc.qt.io/qt-5/qmake-advanced-usage.html
- 
- binfile.files += mindforger
--binfile.path = /usr/bin/
-+binfile.path = $$PREFIX/bin/
- INSTALLS += binfile
- 
- # ########################################
-diff --git a/mindforger.pro b/mindforger.pro
-index bd4f21d..6bb2dbc 100644
---- a/mindforger.pro
-+++ b/mindforger.pro
-@@ -43,20 +43,20 @@ app.depends = lib
- #IMPORTANT: binfile MUST be specified in app/app.pro (project next to/that builds binary)
- 
- docfiles.files += doc/*
--docfiles.path = /usr/share/doc/mindforger/
-+docfiles.path = $$PREFIX/share/doc/mindforger/
- INSTALLS += docfiles
- 
- manfiles.files += man/*
--manfiles.path = /usr/share/man/man1/
-+manfiles.path = $$PREFIX/share/man/man1/
- INSTALLS += manfiles
- 
- iconfiles.files += app/resources/icons/*
--iconfiles.path = /usr/share/icons/mindforger/
-+iconfiles.path = $$PREFIX/share/icons/mindforger/
- INSTALLS += iconfiles
- 
- # experiment w/ file
- shortcutfiles.files += app/resources/gnome-shell/mindforger.desktop
--shortcutfiles.path = /usr/share/applications/
-+shortcutfiles.path = $$PREFIX/share/applications/
- INSTALLS += shortcutfiles
- 
- # eof
diff --git a/pkgs/applications/editors/mindforger/default.nix b/pkgs/applications/editors/mindforger/default.nix
index 512e0f124411..781d8296d01d 100644
--- a/pkgs/applications/editors/mindforger/default.nix
+++ b/pkgs/applications/editors/mindforger/default.nix
@@ -1,9 +1,10 @@
 { mkDerivation
 , cmark-gfm
 , fetchurl
+, fetchpatch
 , qmake
 , qtbase
-, qtwebkit
+, qtwebengine
 , lib
 , wrapGAppsHook
 }:
@@ -17,19 +18,35 @@ mkDerivation rec {
     sha256 = "1pghsw8kwvjhg3jpmjs0n892h2l0pm0cs6ymi8b23fwk0kfj67rd";
   };
 
-  nativeBuildInputs = [ qmake wrapGAppsHook ] ;
-  buildInputs = [ qtbase qtwebkit cmark-gfm ] ;
+  nativeBuildInputs = [ qmake wrapGAppsHook ];
+  buildInputs = [ qtbase qtwebengine cmark-gfm ];
 
   doCheck = true;
 
-  patches = [ ./build.patch ] ;
+  patches = [
+    # this makes the package relocatable - removes hardcoded references to /usr
+    ./paths.patch
+    #  this fixes compilation with QtWebEngine - referencing a commit trying to upstream the change - see https://github.com/dvorka/mindforger/pull/1357
+    (fetchpatch {
+      url = "https://github.com/dvorka/mindforger/commit/d28e2bade0278af1b5249953202810540969026a.diff";
+      sha256 = "sha256-qHKQQNGSc3F9seaOHV0gzBQFFqcTXk91LpKrojjpAUw=";
+    })
+  ];
 
   postPatch = ''
     substituteInPlace lib/src/install/installer.cpp --replace /usr "$out"
     substituteInPlace app/resources/gnome-shell/mindforger.desktop --replace /usr "$out"
+    for f in app/app.pro lib/lib.pro; do
+      substituteInPlace "$f" --replace "QMAKE_CXX = g++" ""
+    done
   '';
 
-  qmakeFlags = [ "-r mindforger.pro" "CONFIG+=mfnoccache" ] ;
+  qmakeFlags = [
+    "-r"
+    "mindforger.pro"
+    "CONFIG+=mfnoccache"
+    "CONFIG+=mfwebengine"
+  ];
 
   meta = with lib; {
     description = "Thinking Notebook & Markdown IDE";
diff --git a/pkgs/applications/editors/mindforger/paths.patch b/pkgs/applications/editors/mindforger/paths.patch
new file mode 100644
index 000000000000..e9b9244f8dbd
--- /dev/null
+++ b/pkgs/applications/editors/mindforger/paths.patch
@@ -0,0 +1,42 @@
+diff --git a/app/app.pro b/app/app.pro
+index 29f9d9e..15fd2ff 100644
+--- a/app/app.pro
++++ b/app/app.pro
+@@ -370,7 +370,7 @@ RESOURCES += \
+ # See http://doc.qt.io/qt-5/qmake-advanced-usage.html
+ 
+ binfile.files += mindforger
+-binfile.path = /usr/bin/
++binfile.path = $$PREFIX/bin/
+ INSTALLS += binfile
+ 
+ # ########################################
+diff --git a/mindforger.pro b/mindforger.pro
+index bd4f21d..6bb2dbc 100644
+--- a/mindforger.pro
++++ b/mindforger.pro
+@@ -43,20 +43,20 @@ app.depends = lib
+ #IMPORTANT: binfile MUST be specified in app/app.pro (project next to/that builds binary)
+ 
+ docfiles.files += doc/*
+-docfiles.path = /usr/share/doc/mindforger/
++docfiles.path = $$PREFIX/share/doc/mindforger/
+ INSTALLS += docfiles
+ 
+ manfiles.files += man/*
+-manfiles.path = /usr/share/man/man1/
++manfiles.path = $$PREFIX/share/man/man1/
+ INSTALLS += manfiles
+ 
+ iconfiles.files += app/resources/icons/*
+-iconfiles.path = /usr/share/icons/mindforger/
++iconfiles.path = $$PREFIX/share/icons/mindforger/
+ INSTALLS += iconfiles
+ 
+ # experiment w/ file
+ shortcutfiles.files += app/resources/gnome-shell/mindforger.desktop
+-shortcutfiles.path = /usr/share/applications/
++shortcutfiles.path = $$PREFIX/share/applications/
+ INSTALLS += shortcutfiles
+ 
+ # eof

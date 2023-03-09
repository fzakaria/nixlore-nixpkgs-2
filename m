From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt-5: add perl to nativeBuildInputs where required
Date: Thu, 09 Mar 2023 07:35:53 +0000
Message-ID: <220287.patch.90946069eca2@nixpkgs.nixlore.dev>
In-Reply-To: <220287@nixpkgs.nixlore.dev>
References: <220287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220287/commits/90946069eca206dfa35781ff142b0ff50d444302
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/modules/qtdeclarative.nix          | 11 +++++++++--
 .../development/libraries/qt-5/modules/qtlocation.nix |  5 ++++-
 .../libraries/qt-5/modules/qtmultimedia.nix           |  3 ++-
 pkgs/development/libraries/qt-5/modules/qtsvg.nix     |  6 +++++-
 .../libraries/qt-5/modules/qtwebchannel.nix           |  5 ++++-
 pkgs/development/libraries/qt-5/modules/qtwebkit.nix  |  2 +-
 6 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
index 89f2672c26dd..dfb70949cac2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
@@ -1,9 +1,16 @@
-{ qtModule, lib, python3, qtbase, qtsvg }:
+{ lib
+, stdenv
+, qtModule
+, python3
+, qtbase
+, qtsvg
+, perl
+}:
 
 qtModule {
   pname = "qtdeclarative";
   qtInputs = [ qtbase qtsvg ];
-  nativeBuildInputs = [ python3 ];
+  nativeBuildInputs = [ python3 perl ];
   outputs = [ "out" "dev" "bin" ];
   preConfigure = ''
     NIX_CFLAGS_COMPILE+=" -DNIXPKGS_QML2_IMPORT_PREFIX=\"$qtQmlPrefix\""
diff --git a/pkgs/development/libraries/qt-5/modules/qtlocation.nix b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
index b5fdc918dc69..94b81632a432 100644
--- a/pkgs/development/libraries/qt-5/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
@@ -1,8 +1,11 @@
-{ lib, stdenv, qtModule, qtbase, qtmultimedia }:
+{ lib, stdenv, qtModule, qtbase, qtmultimedia
+, perl
+}:
 
 qtModule {
   pname = "qtlocation";
   qtInputs = [ qtbase qtmultimedia ];
+  nativeBuildInputs = [ perl ];
   outputs = [ "bin" "out" "dev" ];
   qmakeFlags = lib.optionals stdenv.isDarwin [
      # boost uses std::auto_ptr which has been disabled in clang with libcxx
diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index 41a7eb6776c3..80220afc7e78 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -9,12 +9,13 @@
 , gst-plugins-base
 , libpulseaudio
 , wayland
+, perl
 }:
 
 qtModule {
   pname = "qtmultimedia";
   qtInputs = [ qtbase qtdeclarative ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config perl ];
   buildInputs = [ gstreamer gst-plugins-base ]
     # https://github.com/NixOS/nixpkgs/pull/169336 regarding libpulseaudio
     ++ lib.optionals stdenv.isLinux [ libpulseaudio alsa-lib ]
diff --git a/pkgs/development/libraries/qt-5/modules/qtsvg.nix b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
index 59c7cf67448c..ecbf22df8e59 100644
--- a/pkgs/development/libraries/qt-5/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
@@ -1,7 +1,11 @@
-{ qtModule, qtbase }:
+{ qtModule
+, qtbase
+, perl
+}:
 
 qtModule {
   pname = "qtsvg";
+  nativeBuildInputs = [ perl ];
   qtInputs = [ qtbase ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix b/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
index f49e9e234901..d478b69b2c04 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebchannel.nix
@@ -1,7 +1,10 @@
-{ qtModule, qtbase, qtdeclarative }:
+{ qtModule, qtbase, qtdeclarative
+, perl
+}:
 
 qtModule {
   pname = "qtwebchannel";
+  nativeBuildInputs = [ perl ];
   qtInputs = [ qtbase qtdeclarative ];
   outputs = [ "out" "dev" "bin" ];
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index a70ebd3fb74f..c929f170c96d 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -17,7 +17,7 @@ let
     postPatch = ''
       patchShebangs tests
     '';
-    buildInputs = [ perl ];
+    nativeBuildInputs = [ perl ];
   };
 in
 qtModule {

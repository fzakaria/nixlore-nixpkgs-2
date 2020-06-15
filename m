From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wxsqlite3: create gtk2/3 variants and use them
Date: Mon, 15 Jun 2020 23:52:10 +0000
Message-ID: <90551.patch.0a9017e0ab4a@nixpkgs.nixlore.dev>
In-Reply-To: <90551@nixpkgs.nixlore.dev>
References: <90551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90551/commits/0a9017e0ab4a1accc47023ea0b7fe455a9ea5c43
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wxsqlite3/default.nix  | 14 +++++++++-----
 .../libraries/wxsqliteplus/default.nix            | 15 +++++++++------
 pkgs/top-level/all-packages.nix                   | 14 +++++++++-----
 3 files changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/wxsqlite3/default.nix b/pkgs/development/libraries/wxsqlite3/default.nix
index 9bea7f5e848b..80d888deb43e 100644
--- a/pkgs/development/libraries/wxsqlite3/default.nix
+++ b/pkgs/development/libraries/wxsqlite3/default.nix
@@ -1,13 +1,14 @@
 { stdenv
+, lib
 , fetchFromGitHub
 , autoreconfHook
-, wxGTK
 , sqlite
 , darwin
+, withGtk2 ? false, wxGTK30-gtk2 ? null, wxGTK30-gtk3 ? null
 }:
 
 stdenv.mkDerivation rec {
-  pname = "wxsqlite3";
+  pname = "wxsqlite3-gtk${toString (if withGtk2 then 2 else 3)}";
   version = "4.5.1";
 
   src = fetchFromGitHub {
@@ -19,12 +20,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ wxGTK sqlite ]
-    ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa darwin.stubs.setfile darwin.stubs.rez darwin.stubs.derez ];
+  buildInputs = [ sqlite ]
+    ++ [ (if withGtk2 then wxGTK30-gtk2 else wxGTK30-gtk3) ]
+    ++ lib.optionals stdenv.isDarwin (with darwin; [ apple_sdk.frameworks.Cocoa ] ++ (with stubs; [ setfile rez derez ]));
+
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
-    homepage = "https://utelle.github.io/wxsqlite3/";
     description = "A C++ wrapper around the public domain SQLite 3.x for wxWidgets";
+    homepage = "https://utelle.github.io/wxsqlite3/";
     platforms = platforms.unix;
     maintainers = with maintainers; [ vrthra ];
     license = [ licenses.lgpl2 ];
diff --git a/pkgs/development/libraries/wxsqliteplus/default.nix b/pkgs/development/libraries/wxsqliteplus/default.nix
index 18ecea4cbe18..20c273643b33 100644
--- a/pkgs/development/libraries/wxsqliteplus/default.nix
+++ b/pkgs/development/libraries/wxsqliteplus/default.nix
@@ -1,4 +1,5 @@
-{ stdenv, fetchFromGitHub, wxGTK, wxsqlite3, sqlite }:
+{ stdenv, fetchFromGitHub, sqlite
+, wxGTK30-gtk2, wxsqlite3-gtk2 }:
 
 stdenv.mkDerivation rec {
   pname = "wxsqliteplus";
@@ -11,12 +12,14 @@ stdenv.mkDerivation rec {
     sha256 = "0mgfq813pli56mar7pdxlhwjf5k10j196rs3jd0nc8b6dkzkzlnf";
   };
 
-  buildInputs = [ wxGTK wxsqlite3 sqlite ];
+  buildInputs = [ wxGTK30-gtk2 wxsqlite3-gtk2 sqlite ];
 
   makeFlags = [
-    "LDFLAGS=-L${wxsqlite3}/lib"
+    "LDFLAGS=-L${wxsqlite3-gtk2}/lib"
   ];
 
+  enableParallelBuilding = true;
+
   preBuild = ''
     sed -ie 's|all: $(LIBPREFIX)wxsqlite$(LIBEXT)|all: |g' Makefile
     sed -ie 's|wxsqliteplus$(EXEEXT): $(WXSQLITEPLUS_OBJECTS) $(LIBPREFIX)wxsqlite$(LIBEXT)|wxsqliteplus$(EXEEXT):  $(WXSQLITEPLUS_OBJECTS) |g' Makefile
@@ -24,14 +27,14 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    install -D wxsqliteplus $out/bin/wxsqliteplus
+    install -Dm555 -t $out/bin wxsqliteplus
   '';
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/guanlisheng/wxsqliteplus";
     description = "A simple SQLite database browser built with wxWidgets";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ vrthra ];
     license = licenses.gpl2;
+    maintainers = with maintainers; [ vrthra ];
+    platforms = platforms.unix;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58d88fdfb9fa..74a9d3a420b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15766,7 +15766,7 @@ in
 
   hiawatha = callPackage ../servers/http/hiawatha {};
 
-  home-assistant = callPackage ../servers/home-assistant { 
+  home-assistant = callPackage ../servers/home-assistant {
     python3 = python37;
   };
 
@@ -26454,14 +26454,18 @@ in
 
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
-  wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
-    wxGTK = wxGTK30;
+  wxsqlite3-gtk2 = callPackage ../development/libraries/wxsqlite3 {
+    withGtk2 = true;
   };
 
-  wxsqliteplus = callPackage ../development/libraries/wxsqliteplus {
-    wxGTK = wxGTK30;
+  wxsqlite3-gtk3 = callPackage ../development/libraries/wxsqlite3 {
+    withGtk2 = false;
   };
 
+  wxsqlite3 = wxsqlite3-gtk3;
+
+  wxsqliteplus = callPackage ../development/libraries/wxsqliteplus { };
+
   x11idle = callPackage ../tools/misc/x11idle {};
 
   x11docker = callPackage ../applications/virtualization/x11docker { };

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 13:10:40 +0000
Message-ID: <99465.c704925170@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704925170
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> ”This“ breaks the package: You'd have to substitute pyqt5 in the whole package definition.

It wouldn't have been that bad if `pyqt5` was evaluated only once inside the arguments, but it isn't.

Most of the diff's idea was to let the scope of `python3Packaes.callPackage` tell the package what are the other python modules etc. So here's a version of it with a `let pyqt' = ; in`:

```diff
diff --git i/pkgs/applications/audio/picard/default.nix w/pkgs/applications/audio/picard/default.nix
index 647a4db7827..a200cc2f811 100644
--- i/pkgs/applications/audio/picard/default.nix
+++ w/pkgs/applications/audio/picard/default.nix
@@ -1,15 +1,23 @@
-{ stdenv, pythonPackages, fetchFromGitHub, gettext, chromaprint, qt5
+{ stdenv
+, fetchFromGitHub
+, buildPythonApplication
+, gettext
+, qt5
+, pyqt5_with_qtmultimedia
+, pyqt5
+, mutagen
+, chromaprint
+, discid
+, dateutil
 , enablePlayback ? true
 , gst_all_1
 }:
 
 let
-  pyqt5 = if enablePlayback then
-    pythonPackages.pyqt5_with_qtmultimedia
-  else
-    pythonPackages.pyqt5
-  ;
-in pythonPackages.buildPythonApplication rec {
+  pyqt5' = if enablePlayback then pyqt5_with_qtmultimedia else pyqt5;
+in
+
+buildPythonApplication rec {
   pname = "picard";
   version = "2.4.4";
 
@@ -21,7 +29,7 @@ in pythonPackages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase ]
-    ++ stdenv.lib.optionals (pyqt5.multimediaEnabled) [
+    ++ stdenv.lib.optionals (pyqt5'.multimediaEnabled) [
       qt5.qtmultimedia.bin
       gst_all_1.gstreamer
       gst_all_1.gst-vaapi
@@ -31,8 +39,8 @@ in pythonPackages.buildPythonApplication rec {
     ]
   ;
 
-  propagatedBuildInputs = with pythonPackages; [
-    pyqt5
+  propagatedBuildInputs = [
+    pyqt5'
     mutagen
     chromaprint
     discid
@@ -48,7 +56,7 @@ in pythonPackages.buildPythonApplication rec {
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   ''
-    + stdenv.lib.optionalString (pyqt5.multimediaEnabled) ''
+    + stdenv.lib.optionalString (pyqt5'.multimediaEnabled) ''
       makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
     ''
   ;
```

> This can be done either by using `pythonPackages`, which is _always_ the current python if you are called by `python*.callPackage'`

TBH my only objection is that I find it a bit uglier, but it shouldn't be a blocker :).

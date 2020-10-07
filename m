From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix picard crash: use consistent qt5 version
Date: Wed, 07 Oct 2020 11:20:24 +0000
Message-ID: <99465.c704868661@nixpkgs.nixlore.dev>
In-Reply-To: <99465@nixpkgs.nixlore.dev>
References: <99465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99465#issuecomment-704868661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that _if_ we switch to `python3Packages.callPackage`, we might as well do this:

```diff
diff --git i/pkgs/applications/audio/picard/default.nix w/pkgs/applications/audio/picard/default.nix
index 647a4db7827..f3b7a7bcfa2 100644
--- i/pkgs/applications/audio/picard/default.nix
+++ w/pkgs/applications/audio/picard/default.nix
@@ -1,15 +1,19 @@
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
 
-let
-  pyqt5 = if enablePlayback then
-    pythonPackages.pyqt5_with_qtmultimedia
-  else
-    pythonPackages.pyqt5
-  ;
-in pythonPackages.buildPythonApplication rec {
+buildPythonApplication rec {
   pname = "picard";
   version = "2.4.4";
 
@@ -31,8 +35,8 @@ in pythonPackages.buildPythonApplication rec {
     ]
   ;
 
-  propagatedBuildInputs = with pythonPackages; [
-    pyqt5
+  propagatedBuildInputs = [
+    (if enablePlayback then pyqt5_with_qtmultimedia else pyqt5)
     mutagen
     chromaprint
     discid
```

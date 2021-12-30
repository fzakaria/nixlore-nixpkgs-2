From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 15:55:40 +0000
Message-ID: <152733.c1003086671@nixpkgs.nixlore.dev>
In-Reply-To: <152733@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#issuecomment-1003086671
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I got this working without using `strictDeps = false` like this:
```diff
diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
index 3a3a73c5c72..87810c7d11e 100644
--- a/pkgs/applications/audio/soundconverter/default.nix
+++ b/pkgs/applications/audio/soundconverter/default.nix
@@ -14,18 +14,22 @@ python3Packages.buildPythonApplication rec {
   doCheck = false;
 
   buildInputs = with pkgs; [
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-ugly
     gtk3
-    intltool
     python3Packages.distutils_extra
     wrapGAppsHook
   ];
 
+  nativeBuildInputs = with pkgs; [
+    intltool
+    gobject-introspection
+  ];
+
   propagatedBuildInputs = with pkgs; [
     gobject-introspection
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-ugly
     python3Packages.pygobject3
   ];
 
@@ -35,8 +39,6 @@ python3Packages.buildPythonApplication rec {
       "DATA_PATH = '$out/share/soundconverter'"
   '';
 
-  strictDeps = false;
-
   meta = with lib; {
     homepage = "https://soundconverter.org/";
     description = "Leading audio file converter for the GNOME Desktop";
```
Not sure why but it appears `gobject-introspection` needs to be both in `nativeBuildInputs` and `propagatedBuildInputs` because if it's not in `propagatedBuildInputs` I get:
```
soundconverter needs GTK >= 3.0 (Error: "Namespace GstPbutils not available")
```
And if it's not in `nativeBuildInputs`, then I get:
```
GLib-GIO-ERROR **: 16:53:53.141: No GSettings schemas are installed on the system
```

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 13:32:15 +0000
Message-ID: <121711.c874763405@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-874763405
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is multiple files, it would be nice to move them into a subdirectory.

Also, I tried switching to the pygobject but we will need to add bash to Inkscape’s interpreter list.
```patch
diff --git a/pkgs/applications/graphics/inkscape/extensions/textext.nix b/pkgs/applications/graphics/inkscape/extensions/textext.nix
index 29e001bfca8..4da59dba952 100644
--- a/pkgs/applications/graphics/inkscape/extensions/textext.nix
+++ b/pkgs/applications/graphics/inkscape/extensions/textext.nix
@@ -5,9 +5,12 @@
 , pdflatex
 , lualatex
 , python3
+, wrapGAppsHook
+, gobject-introspection
+, gtk3
 }:
 
-python3.pkgs.buildPythonPackage rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "textext";
   version = "1.3.1";
 
@@ -25,17 +28,36 @@ python3.pkgs.buildPythonPackage rec {
       src = ./textext-paths.patch;
       inherit pdflatex lualatex;
     })
+
+    # Since we are wrapping the extension, we need to change the interpreter
+    # from Python to Bash.
+    ./textext/interpreter.patch
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk3
   ];
 
   propagatedBuildInputs = [
     # GTK is recommended, but I haven't looked into pkgs.pygobject3 yet
     # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
-    python3.pkgs.tkinter
+    python3.pkgs.pygobject3
   ];
 
+  # strictDeps do not play nicely with introspection setup hooks.
+  strictDeps = false;
+
   # textext doesn't have a 'bdist_wheel' target
   dontUseSetuptoolsBuild = true;
 
+  # Avoid wrapping two times by just using Python’s wrapping.
+  dontWrapGApps = true;
+
   buildPhase = ''
     runHook preBuild
 
@@ -62,6 +84,17 @@ python3.pkgs.buildPythonPackage rec {
     runHook postInstall
   '';
 
+  preFixup = ''
+    # Prepare for wrapping
+    chmod +x "$out/share/inkscape/extensions/textext/__main__.py"
+    sed -i '1i#!/usr/bin/env python3' "$out/share/inkscape/extensions/textext/__main__.py"
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapPythonProgramsIn "$out/share/inkscape/extensions/textext" "$out $pythonPath"
+  '';
+
   meta = with lib; {
     description = "Re-editable LaTeX graphics for Inkscape";
     homepage = "https://textext.github.io/textext/";
diff --git a/pkgs/applications/graphics/inkscape/extensions/textext/interpreter.patch b/pkgs/applications/graphics/inkscape/extensions/textext/interpreter.patch
new file mode 100644
index 00000000000..39dcdb76eff
--- /dev/null
+++ b/pkgs/applications/graphics/inkscape/extensions/textext/interpreter.patch
@@ -0,0 +1,12 @@
+diff --git a/textext/textext.inx b/textext/textext.inx
+index b1c8835..1cdf7b3 100644
+--- a/textext/textext.inx
++++ b/textext/textext.inx
+@@ -8,6 +8,6 @@
+     </effects-menu>
+   </effect>
+   <script>
+-    <command location="inx" interpreter="python">__main__.py</command>
++    <command location="inx" interpreter="bash">__main__.py</command>
+   </script>
+ </inkscape-extension>
```

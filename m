From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Tue, 16 Nov 2021 05:17:25 +0000
Message-ID: <131891.c969868897@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-969868897
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, there are some limitations with regards to referencing `$out`. Here is a potential option:
```diff
diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index 1c5285ff0d2..1b501bb6a81 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -39,7 +39,15 @@ mkYarnPackage rec {
     sha256 = pinData.desktopYarnHash;
   };
 
-  nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.isDarwin makeicns ;
+  nativeBuildInputs = [
+    makeWrapper
+    (makeDarwinApplication {
+      name = "element-desktop";
+      exec = "$out/bin/${executableName}";
+      icon = "$out/share/element/electron/build/icons/element.icns";
+      version = version;
+    })
+  ] ++ lib.optional stdenv.isDarwin makeicns ;
 
   seshat = callPackage ./seshat { inherit CoreServices; };
   keytar = callPackage ./keytar { inherit Security AppKit; };
@@ -58,10 +66,6 @@ mkYarnPackage rec {
     runHook postBuild
   '';
 
-  darwinIconCmds = ''
-    makeicns -in $out/share/element/electron/build/icons/512x512.png -out $out/share/element/electron/build/icons/element.icns
-  '';
-
   installPhase = ''
     # resources
     mkdir -p "$out/share/element"
@@ -86,7 +90,9 @@ mkYarnPackage rec {
     # executable wrapper
     makeWrapper '${electron_exec}' "$out/bin/${executableName}" \
       --add-flags "$out/share/element/electron${lib.optionalString useWayland " --enable-features=UseOzonePlatform --ozone-platform=wayland"}"
-  '' + lib.optionalString stdenv.isDarwin darwinApplicationCmds + darwinIconCmds;
+  '' + lib.optionalString stdenv.isDarwin ''
+    makeicns -in $out/share/element/electron/build/icons/512x512.png -out $out/share/element/electron/build/icons/element.icns
+  '';
 
   # Do not attempt generating a tarball for element-web again.
   # note: `doDist = false;` does not work.
@@ -112,13 +118,6 @@ mkYarnPackage rec {
 
   passthru.updateScript = ./update.sh;
 
-  darwinApplicationCmds = makeDarwinApplication {
-    name = "element-desktop";
-    exec = "$out/bin/${executableName}";
-    icon = "$out/share/element/electron/build/icons/element.icns";
-    version = version;
-  };
-
   meta = with lib; {
     description = "A feature-rich client for Matrix.org";
     homepage = "https://element.io/";
diff --git a/pkgs/build-support/make-darwin-application/default.nix b/pkgs/build-support/make-darwin-application/default.nix
index 17cdd49cdcd..57c711a433a 100644
--- a/pkgs/build-support/make-darwin-application/default.nix
+++ b/pkgs/build-support/make-darwin-application/default.nix
@@ -1,6 +1,6 @@
 # given a package with an executable and an icon, make a darwin application for it.
 
-{ lib }:
+{ lib, writeShellScript }:
 
 { name # The name of the Application file
 , exec
@@ -38,7 +38,8 @@ let
       "</plist>"
     ];
 in
-  ''
+  writeShellScript "make-darwin-application-${name}" (''
+    function makeDarwinApplicationPhase() {
     mkdir -p "$out/Applications/${name}.app/Contents/MacOS"
     mkdir -p "$out/Applications/${name}.app/Contents/Resources"
     cat > "$out/Applications/${name}.app/Contents/Info.plist" <<EOF
@@ -51,4 +52,8 @@ in
     chmod +x "$out/Applications/${name}.app/Contents/MacOS/${name}"
   '' + lib.optionalString (icon != null) ''
     ln -s ${icon} $out/Applications/${name}.app/Contents/Resources/${name}.icns
-  ''
+  '' + ''
+    }
+
+    preDistPhases+=" makeDarwinApplicationPhase"
+  '')
```
This suffers from conflicts between several such hooks, but that can be mitigated by adding an extra unique suffix to the phase name.

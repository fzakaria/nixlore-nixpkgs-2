From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: Fix STEP format support
Date: Wed, 21 Sep 2022 13:17:48 +0000
Message-ID: <191824.c1253698381@nixpkgs.nixlore.dev>
In-Reply-To: <191824@nixpkgs.nixlore.dev>
References: <191824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191824#issuecomment-1253698381
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the following change, but `LD_LIBRARY_PATH` does not seem to end up in the wrapper and it errors out that it didn't find the library below `$out/bin/`, so I think this is somewhat hardcoded.

```
diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 2c9d893f057..26647cd62d3 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -57,8 +57,6 @@ stdenv.mkDerivation rec {
     wrapGAppsHook
   ];
 
-  dontWrapGApps = true;
-
   buildInputs = [
     binutils
     boost
@@ -149,14 +147,18 @@ stdenv.mkDerivation rec {
   postInstall = ''
     ln -s "$out/bin/prusa-slicer" "$out/bin/prusa-gcodeviewer"
 
+    mkdir -p "$out/lib"
+    mv -v $out/bin/*.so $out/lib/
+
     mkdir -p "$out/share/pixmaps/"
     ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer.png" "$out/share/pixmaps/PrusaSlicer.png"
     ln -s "$out/share/PrusaSlicer/icons/PrusaSlicer-gcodeviewer_192px.png" "$out/share/pixmaps/PrusaSlicer-gcodeviewer.png"
   '';
 
-  postFixup = ''
-    wrapProgram "$out/bin/prusa-slicer" \
-      "''${gappsWrapperArgs[@]}"
+  preFixup = ''
+    gappsWraggerArgs+=(
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+    )
   '';
 
   meta = with lib; {
```

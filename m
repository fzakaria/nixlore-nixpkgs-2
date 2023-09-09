From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Sat, 09 Sep 2023 13:50:09 +0000
Message-ID: <242480.r1618641333@nixpkgs.nixlore.dev>
In-Reply-To: <242480@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#pullrequestreview-1618641333
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey I've revamped your PR with this big diff below. I took heavy inspiration from how 0ad is packaged. Basically cleanup of the style, adding the `cc-by-nc-20`license instead of half-baking it into `meta.license` (could be useful for someone else), and using symlinks instead of copying the data and having it twice in nix store. The whole thing compiles.

I'm just having doubts on the symlink part. You said that for some reason the game can't access files behind symlinks ? I didn't understand why not.

When running `./result/bin/.starruler2-wrapped` it clearly doesn't have the assets, so I get these errors:
```
Could not open 'data/objects.txt'
Could not open 'data/empire_states.txt'
```

but running `./result/bin/starruler2` I see no errors. So looks like it can find them, doesn't it ?

However for some reason the game keeps staying black for me. I suspect that my computer is simply too weak to run it, but I'm not sure. Could you check if the game runs properly for you ?

Also assuming you're applying my patch, split your commits into 2, in this order:
1. "licenses: add cc-by-nc-20" for the commit which only adds a new license to the licenses.nix file
2. "starruler2: init at 2022-08-30" for the rest

The diff:
```
diff --git a/lib/licenses.nix b/lib/licenses.nix
index 599e8ee53c93..6b916188286e 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -282,6 +282,12 @@ in mkLicense lset) ({
     free = false;
   };
 
+  cc-by-nc-20 = {
+    spdxId = "CC-BY-NC-2.0";
+    fullName = "Creative Commons Attribution Non Commercial 2.0 Unported";
+    free = false;
+  };
+
   cc-by-nc-30 = {
     spdxId = "CC-BY-NC-3.0";
     fullName = "Creative Commons Attribution Non Commercial 3.0 Unported";
diff --git a/pkgs/games/starruler2/data.nix b/pkgs/games/starruler2/data.nix
index be6dcee32a97..452c86483f65 100644
--- a/pkgs/games/starruler2/data.nix
+++ b/pkgs/games/starruler2/data.nix
@@ -1,11 +1,12 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
+{ lib
+, stdenv
+, fetchFromGitHub
 }:
+
 stdenv.mkDerivation {
   pname = "starruler2-data";
   version = "2022-08-30";
+
   src = fetchFromGitHub {
     owner = "OpenSRProject";
     repo = "OpenStarRuler-Data";
@@ -14,22 +15,20 @@ stdenv.mkDerivation {
   };
 
   installPhase = ''
+    runHook preInstall
+
     dir="$out/share/games/starruler2"
     mkdir -p $dir
     mv data locales maps mods scripts credits.txt sr2.icns sr2.ico "$dir"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
-    description = "A massive-scale 4X/RTS game set in space";
+    description = "A massive-scale 4X/RTS game set in space -- data files";
     homepage = "https://github.com/OpenSRProject/OpenStarRuler-Data";
-    license = with licenses; [
-      mit
-      {
-        spdxId = "CC-BY-NC-2.0";
-        fullName = "Creative Commons Attribution Non Commercial 2.0 Unported";
-        free = false;
-      }
-    ]; # Art assets are licensed as CC-BY-NC 2.0.
-    maintainers = [maintainers.justinlovinger];
+    license = licenses.cc-by-nc-20;
+    maintainers = with maintainers; [ justinlovinger ];
+    hydraPlatforms = [ ];
   };
 }
diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
index 16b25c62f08c..45e97c98d8fd 100644
--- a/pkgs/games/starruler2/default.nix
+++ b/pkgs/games/starruler2/default.nix
@@ -1,65 +1,36 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  makeWrapper,
-  # Path to directory containing music for the game,
-  # such as `data/music` from the commercial version.
-  musicPath ? null,
-  # Paths of mods to add.
-  modPaths ? [],
-}: let
+{ lib
+, buildEnv
+, callPackage
+, makeWrapper
+# Path to directory containing music for the game,
+# such as `data/music` from the commercial version.
+, musicPath ? null
+# Paths of mods to add.
+, modPaths ? [ ]
+}:
+
+let
   data = callPackage ./data.nix {};
   engine = callPackage ./engine.nix {};
-in
-  # The game cannot access files outside the working directory,
-  # so it cannot access files behind symlinks.
-  stdenv.mkDerivation {
-    pname = "starruler2";
-    version = lib.trivial.max data.version engine.version;
+in buildEnv {
+  name = "starruler2-${engine.version}"; # no pname/version for buildEnv ? sad
 
-    phases = ["installPhase"];
+  nativeBuildInputs = [ makeWrapper ];
 
-    nativeBuildInputs = [makeWrapper];
+  paths = [ data engine ];
 
-    installPhase = ''
-      game="$out/share/games/starruler2"
-      mkdir -p "$out/bin"
+  pathsToLink = [ "/" "/bin" ];
 
-      cp -r "${data}/share" "$out/share"
-      chmod -R u+w "$out/share"
+  postBuild = ''
+    game="$out/share/games/starruler2"
+    wrapProgram "$out/bin/starruler2" --chdir "$game"
+  '' + lib.optionalString (musicPath != null) ''
+    cp -r "${musicPath}" "$game/data/music"
+  '' + lib.optionalString (modPaths != [ ]) ''
+    cp -r ${lib.concatStringsSep " " (map (path: ''"${path}"'') modPaths)} "$game/mods"
+  '';
 
-      ${
-        if musicPath != null
-        then ''
-          cp -r "${musicPath}" "$game/data/music"
-        ''
-        else ""
-      }
-
-      ${
-        if modPaths != []
-        then ''
-          cp -r ${lib.concatStringsSep " " (map (path: ''"${path}"'') modPaths)} "$game/mods"
-        ''
-        else ""
-      }
-
-      makeWrapper "${engine}/bin/starruler2" "$out/bin/starruler2" --chdir "$game"
-    '';
-
-    meta = with lib; {
-      description = "A massive-scale 4X/RTS game set in space";
-      homepage = "https://github.com/OpenSRProject";
-      license = with licenses; [
-        mit
-        {
-          spdxId = "CC-BY-NC-2.0";
-          fullName = "Creative Commons Attribution Non Commercial 2.0 Unported";
-          free = false;
-        }
-      ]; # Art assets are licensed as CC-BY-NC 2.0.
-      platforms = engine.meta.platforms;
-      maintainers = [maintainers.justinlovinger];
-    };
-  }
+  meta = engine.meta // {
+    hydraPlatforms = [ ];
+  };
+}
diff --git a/pkgs/games/starruler2/engine.nix b/pkgs/games/starruler2/engine.nix
index c8c4c4c4908d..bff42edb5342 100644
--- a/pkgs/games/starruler2/engine.nix
+++ b/pkgs/games/starruler2/engine.nix
@@ -1,26 +1,27 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bzip2,
-  cmake,
-  curl,
-  freetype,
-  glew,
-  libGLU,
-  libogg,
-  libpng,
-  libvorbis,
-  libXi,
-  libXrandr,
-  libXxf86vm,
-  openal,
-  which,
-  zlib,
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, which
+, bzip2
+, curl
+, freetype
+, glew
+, libGLU
+, libogg
+, libpng
+, libvorbis
+, libXi
+, libXrandr
+, libXxf86vm
+, openal
+, zlib
 }:
+
 stdenv.mkDerivation {
   pname = "starruler2-engine";
   version = "2022-05-27";
+
   src = fetchFromGitHub {
     owner = "OpenSRProject";
     repo = "OpenStarRuler";
@@ -58,8 +59,12 @@ stdenv.mkDerivation {
   enableParallelBuilding = true;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/bin"
     mv bin/lin64/StarRuler2.bin "$out/bin/starruler2"
+
+    runHook postInstall
   '';
 
   meta = with lib; {
@@ -71,7 +76,7 @@ stdenv.mkDerivation {
     # and changes to `installPhase`,
     # at the least.
     # Darwin may require upstream changes.
-    platforms = ["x86_64-linux"];
-    maintainers = [maintainers.justinlovinger];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ justinlovinger ];
   };
 }
```

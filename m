From: "alexandre-lavoie" <alexandre.lavoie00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] corsix-th: init at 0.64
Date: Mon, 24 May 2021 18:57:40 +0000
Message-ID: <124286.patch.969edc6e2146@nixpkgs.nixlore.dev>
In-Reply-To: <124286@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286/commits/969edc6e2146c23d5648be912f770f5c248ff5a8
X-GitHub-Login: alexandre-lavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes most features outlined in: https://github.com/CorsixTH/CorsixTH/pull/1881

Had to remove AnimView for compability.
---
 pkgs/games/corsix-th/anim-view.nix  | 43 ++++++++++++++++
 pkgs/games/corsix-th/corsix-th.nix  | 80 +++++++++++++++++++++++++++++
 pkgs/games/corsix-th/default.nix    | 17 ++++++
 pkgs/games/corsix-th/level-edit.nix | 40 +++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 5 files changed, 182 insertions(+)
 create mode 100644 pkgs/games/corsix-th/anim-view.nix
 create mode 100644 pkgs/games/corsix-th/corsix-th.nix
 create mode 100644 pkgs/games/corsix-th/default.nix
 create mode 100644 pkgs/games/corsix-th/level-edit.nix

diff --git a/pkgs/games/corsix-th/anim-view.nix b/pkgs/games/corsix-th/anim-view.nix
new file mode 100644
index 000000000000..b32b872ee12c
--- /dev/null
+++ b/pkgs/games/corsix-th/anim-view.nix
@@ -0,0 +1,43 @@
+{ baseName ? "corsix-th", version ? "trunk", stdenv, lib, githubSource, cmake, wxGTK30 }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+    inherit version;
+
+    pname = "${baseName}-animview";
+
+    src = githubSource;
+
+    nativeBuildInputs = [
+        cmake
+    ];
+
+    buildInputs = [ wxGTK30 ];
+    
+    cmakeFlags = [
+        "-DBUILD_CORSIXTH=OFF"
+        "-DBUILD_ANIMVIEW=ON"
+    ];
+
+    makeFlags = [
+        "AnimView"
+    ];
+
+    postInstall = ''
+        mkdir -p $out/bin
+
+        cp $out/AnimView/AnimView $out/bin/${pname}
+
+        rm -rf $out/AnimView
+    '';
+
+    meta = with lib; {
+        description = "Open source clone of Theme Hospital";
+        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+        homepage = "https://github.com/CorsixTH/CorsixTH";
+        maintainers = with maintainers; [ alexandre-lavoie ];
+        license = licenses.mit;
+        platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
new file mode 100644
index 000000000000..dc039be7ee93
--- /dev/null
+++ b/pkgs/games/corsix-th/corsix-th.nix
@@ -0,0 +1,80 @@
+{ baseName ? "corsix-th", version ? "trunk", stdenv, cmake, lib, githubSource, SDL2, lua5_3, makeWrapper
+, SDL2_mixer ? null, soundfont-fluid ? null, fluidsynth ? null, ffmpeg ? null, freetype ? null, doxygen ? null, catch2 ? null
+, audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false
+}:
+
+with lib;
+
+let
+    lua = {
+        env = lua5_3.withPackages(ps: with ps; [ lpeg luafilesystem ]);
+        packageDir = "${lua.env.outPath}/lib/lua/5.3";
+    };
+
+    SDL2_mixer_fluid = if audioSupport then SDL2_mixer.overrideAttrs(old: rec { 
+        configureFlags = old.configureFlags ++ [ 
+            " --enable-music-midi-fluidsynth-shared"
+            " --disable-music-midi-timidity"
+        ]; 
+    }) else null;
+in 
+stdenv.mkDerivation rec {
+    inherit version;
+
+    pname = "${baseName}";
+
+    src = githubSource;
+
+    nativeBuildInputs = [
+        cmake
+        makeWrapper
+    ];
+
+    buildInputs = [
+        lua.env
+        SDL2
+    ]
+        ++ optional audioSupport SDL2_mixer_fluid
+        ++ optionals (audioSupport && stdenv.isLinux) [ soundfont-fluid fluidsynth ]
+        ++ optional freetypeSupport freetype
+        ++ optional movieSupport ffmpeg
+        ++ optional buildDocs doxygen
+        ++ optional enableUnitTests catch2
+    ;
+    
+    cmakeFlags = [ 
+        "-DLUA_DIR=${lua.env.outPath}"
+        "-DLUA_PACKAGES_DIR=${lua.packageDir}"
+        "-DSDL_LIBRARY=${SDL2.outPath}/lib/libSDL2.so"
+        "-DSDL_INCLUDE_DIR=${SDL2.dev.outPath}/include/SDL2"
+
+        "-DFFMPEG_DIR=${optionalString movieSupport ffmpeg.outPath}"
+        "-DFREETYPE_DIR=${optionalString freetypeSupport freetype.outPath}"
+        "-DSDL_MIXER_DIR=${optionalString audioSupport SDL2_mixer.outPath}"
+    ]
+        ++ optional (!audioSupport) "-DWITH_AUDIO=OFF"
+        ++ optional (!freetypeSupport) "-DWITH_FREETYPE2=OFF"
+        ++ optional (!movieSupport) "-DWITH_MOVIES=OFF"
+        ++ optional enableUnitTests "-DENABLE_UNIT_TESTS=ON"
+    ;
+
+    preFixup = ''
+        cp -a "${lua.packageDir}"/. $out/share/corsix-th/
+    '';
+
+    postInstall = ''
+        mkdir -p $out/share/bin
+        mv $out/bin/${baseName} $out/share/bin
+        makeWrapper $out/share/bin/${baseName} $out/bin/${baseName} \
+            --set SDL_SOUNDFONTS ${soundfont-fluid.outPath}/share/soundfonts/FluidR3_GM2-2.sf2
+    '';
+
+    meta = with lib; {
+        description = "Open source clone of Theme Hospital";
+        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+        homepage = "https://github.com/CorsixTH/CorsixTH";
+        maintainers = with maintainers; [ alexandre-lavoie ];
+        license = licenses.mit;
+        platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
new file mode 100644
index 000000000000..325511d25669
--- /dev/null
+++ b/pkgs/games/corsix-th/default.nix
@@ -0,0 +1,17 @@
+{ fetchFromGitHub, lib, newScope, audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false, buildAnimView ? true, buildLevelEdit ? true }:
+
+let
+    baseName = "corsix-th";
+    version = "0.64";
+    githubSource = fetchFromGitHub {
+        owner = "CorsixTH";
+        repo = "CorsixTH";
+        rev = "8741d41eb5de865c633e023bcb512b779c131c5e";
+        sha256 = "0chh9cv2kdc39sr0x8hclcyzd8dz2y6grgagqzkvr7j570wa5cqh";
+    };
+in
+lib.makeScope newScope (self: with self; {
+    corsix-th = callPackage ./corsix-th.nix { inherit baseName; inherit version; inherit githubSource; inherit audioSupport; inherit movieSupport; inherit freetypeSupport; inherit buildDocs; inherit enableUnitTests; };
+    # anim-view = if buildAnimView then callPackage ./anim-view.nix { inherit baseName; inherit version; inherit githubSource; } else null;
+    level-edit = if buildLevelEdit then callPackage ./level-edit.nix { inherit baseName; inherit version; inherit githubSource; } else null;
+})
diff --git a/pkgs/games/corsix-th/level-edit.nix b/pkgs/games/corsix-th/level-edit.nix
new file mode 100644
index 000000000000..d70d9ff6e97c
--- /dev/null
+++ b/pkgs/games/corsix-th/level-edit.nix
@@ -0,0 +1,40 @@
+{ baseName ? "corsixth", version ? "trunk", stdenv, lib, githubSource, openjdk11, makeWrapper, ant }:
+
+with lib;
+
+stdenv.mkDerivation rec {
+    inherit version;
+
+    pname = "${baseName}-leveledit";
+
+    src = "${githubSource}/LevelEdit";
+
+    nativeBuildInputs = [
+        openjdk11
+        makeWrapper
+        ant
+    ];
+
+    buildPhase = ''
+        ant init compile dist
+    '';
+
+    installPhase = ''
+        mkdir -p $out/bin $out/share/java
+
+        cp dist/LevelEdit.jar $out/share/java
+
+        makeWrapper ${openjdk11}/bin/java $out/bin/${pname} \
+            --add-flags "-jar $out/share/java/LevelEdit.jar" \
+            --prefix PATH : "$wrappedPath"
+    ''; 
+
+    meta = with lib; {
+        description = "Open source clone of Theme Hospital";
+        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+        homepage = "https://github.com/CorsixTH/CorsixTH";
+        maintainers = with maintainers; [ alexandre-lavoie ];
+        license = licenses.mit;
+        platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2a6953067e0..6dcdfe578bcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2201,6 +2201,8 @@ in
 
   corosync = callPackage ../servers/corosync { };
 
+  corsix-th = callPackage ../games/corsix-th { };
+
   cowsay = callPackage ../tools/misc/cowsay { };
 
   czkawka = callPackage ../tools/misc/czkawka { };

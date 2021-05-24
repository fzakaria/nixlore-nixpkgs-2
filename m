From: "alexandre-lavoie" <alexandre.lavoie00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] corsix-th: formatting fixes according to review.
Date: Mon, 24 May 2021 18:57:42 +0000
Message-ID: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
In-Reply-To: <124286@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286/commits/2b421c0921d93d8d8183d2f52e1c1393312c9ffc
X-GitHub-Login: alexandre-lavoie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/corsix-th/anim-view.nix  |  52 ++++++-------
 pkgs/games/corsix-th/corsix-th.nix  | 114 +++++++++++++---------------
 pkgs/games/corsix-th/default.nix    |  24 +++---
 pkgs/games/corsix-th/level-edit.nix |  54 +++++++------
 4 files changed, 114 insertions(+), 130 deletions(-)

diff --git a/pkgs/games/corsix-th/anim-view.nix b/pkgs/games/corsix-th/anim-view.nix
index b482ef2eff82..a16945a3a42d 100644
--- a/pkgs/games/corsix-th/anim-view.nix
+++ b/pkgs/games/corsix-th/anim-view.nix
@@ -1,43 +1,37 @@
 { baseName ? "corsix-th", version ? "trunk", stdenv, lib, githubSource, cmake, wxGTK30 }:
 
-with lib;
-
 stdenv.mkDerivation rec {
-    inherit version;
+  inherit version;
 
-    pname = "${baseName}-animview";
+  pname = "${baseName}-animview";
 
-    src = githubSource;
+  src = githubSource;
 
-    nativeBuildInputs = [
-        cmake
-    ];
+  nativeBuildInputs = [ cmake ];
 
-    buildInputs = [ wxGTK30 ];
+  buildInputs = [ wxGTK30 ];
 
-    cmakeFlags = [
-        "-DBUILD_CORSIXTH=OFF"
-        "-DBUILD_ANIMVIEW=ON"
-    ];
+  cmakeFlags = [
+    "-DBUILD_CORSIXTH=OFF"
+    "-DBUILD_ANIMVIEW=ON"
+  ];
 
-    makeFlags = [
-        "AnimView"
-    ];
+  makeFlags = [ "AnimView" ];
 
-    postInstall = ''
-        mkdir -p $out/bin
+  postInstall = ''
+    mkdir -p $out/bin
 
-        cp $out/AnimView/AnimView $out/bin/${pname}
+    cp $out/AnimView/AnimView $out/bin/${pname}
 
-        rm -rf $out/AnimView
-    '';
+    rm -r $out/AnimView
+  '';
 
-    meta = with lib; {
-        description = "Open source clone of Theme Hospital";
-        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
-        homepage = "https://github.com/CorsixTH/CorsixTH";
-        maintainers = with maintainers; [ alexandre-lavoie ];
-        license = licenses.mit;
-        platforms = platforms.linux;
-    };
+  meta = with lib; {
+    description = "Open source clone of Theme Hospital";
+    longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+    homepage = "https://github.com/CorsixTH/CorsixTH";
+    maintainers = with maintainers; [ alexandre-lavoie ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
index 52ced864bac7..2c81dbe69816 100644
--- a/pkgs/games/corsix-th/corsix-th.nix
+++ b/pkgs/games/corsix-th/corsix-th.nix
@@ -1,80 +1,72 @@
-{ baseName ? "corsix-th", version ? "trunk", stdenv, cmake, lib, githubSource, SDL2, lua5_3, makeWrapper
-, SDL2_mixer ? null, soundfont-fluid ? null, fluidsynth ? null, ffmpeg ? null, freetype ? null, doxygen ? null, catch2 ? null
-, audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false
-}:
+{ baseName ? "corsix-th", version ? "trunk", audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false, stdenv, cmake, lib, githubSource, SDL2, lua5_3, makeWrapper, SDL2_mixer, soundfont-fluid, fluidsynth, ffmpeg, freetype, doxygen, catch2 }:
 
 with lib;
 
 let
-    lua = {
-        env = lua5_3.withPackages(ps: with ps; [ lpeg luafilesystem ]);
-        packageDir = "${lua.env.outPath}/lib/lua/5.3";
-    };
+  lua = {
+    env = lua5_3.withPackages (ps: with ps; [ lpeg luafilesystem ]);
+    packageDir = "${lua.env.outPath}/lib/lua/5.3";
+  };
 
-    SDL2_mixer_fluid = if audioSupport then SDL2_mixer.overrideAttrs(old: rec {
-        configureFlags = old.configureFlags ++ [
+  SDL2_mixer_fluid =
+    if audioSupport then
+      SDL2_mixer.overrideAttrs
+        (old: rec {
+          configureFlags = old.configureFlags ++ [
             " --enable-music-midi-fluidsynth-shared"
             " --disable-music-midi-timidity"
-        ];
-    }) else null;
+          ];
+        }) else null;
 in
 stdenv.mkDerivation rec {
-    inherit version;
+  inherit version;
 
-    pname = "${baseName}";
+  pname = baseName;
 
-    src = githubSource;
+  src = githubSource;
 
-    nativeBuildInputs = [
-        cmake
-        makeWrapper
-    ];
+  nativeBuildInputs = [ cmake makeWrapper ];
 
-    buildInputs = [
-        lua.env
-        SDL2
-    ]
-        ++ optional audioSupport SDL2_mixer_fluid
-        ++ optionals (audioSupport && stdenv.isLinux) [ soundfont-fluid fluidsynth ]
-        ++ optional freetypeSupport freetype
-        ++ optional movieSupport ffmpeg
-        ++ optional buildDocs doxygen
-        ++ optional enableUnitTests catch2
-    ;
+  buildInputs = [ lua.env SDL2 ]
+    ++ optional audioSupport SDL2_mixer_fluid
+    ++ optionals (audioSupport && stdenv.isLinux) [ soundfont-fluid fluidsynth ]
+    ++ optional freetypeSupport freetype
+    ++ optional movieSupport ffmpeg
+    ++ optional buildDocs doxygen
+    ++ optional enableUnitTests catch2;
 
-    cmakeFlags = [
-        "-DLUA_DIR=${lua.env.outPath}"
-        "-DLUA_PACKAGES_DIR=${lua.packageDir}"
-        "-DSDL_LIBRARY=${SDL2.outPath}/lib/libSDL2.so"
-        "-DSDL_INCLUDE_DIR=${SDL2.dev.outPath}/include/SDL2"
+  cmakeFlags = [
+    "-DLUA_DIR=${lua.env}"
+    "-DLUA_PACKAGES_DIR=${lua.packageDir}"
+    "-DSDL_LIBRARY=${SDL2}/lib/libSDL2.so"
+    "-DSDL_INCLUDE_DIR=${SDL2.dev}/include/SDL2"
 
-        "-DFFMPEG_DIR=${optionalString movieSupport ffmpeg.outPath}"
-        "-DFREETYPE_DIR=${optionalString freetypeSupport freetype.outPath}"
-        "-DSDL_MIXER_DIR=${optionalString audioSupport SDL2_mixer.outPath}"
-    ]
-        ++ optional (!audioSupport) "-DWITH_AUDIO=OFF"
-        ++ optional (!freetypeSupport) "-DWITH_FREETYPE2=OFF"
-        ++ optional (!movieSupport) "-DWITH_MOVIES=OFF"
-        ++ optional enableUnitTests "-DENABLE_UNIT_TESTS=ON"
-    ;
+    "-DFFMPEG_DIR=${optionalString movieSupport ffmpeg}"
+    "-DFREETYPE_DIR=${optionalString freetypeSupport freetype}"
+    "-DSDL_MIXER_DIR=${optionalString audioSupport SDL2_mixer}"
+  ]
+  ++ optional (!audioSupport) "-DWITH_AUDIO=OFF"
+  ++ optional (!freetypeSupport) "-DWITH_FREETYPE2=OFF"
+  ++ optional (!movieSupport) "-DWITH_MOVIES=OFF"
+  ++ optional enableUnitTests "-DENABLE_UNIT_TESTS=ON";
 
-    preFixup = ''
-        cp -a "${lua.packageDir}"/. $out/share/corsix-th/
-    '';
+  preFixup = ''
+    cp -a "${lua.packageDir}"/. $out/share/corsix-th/
+  '';
 
-    postInstall = ''
-        mkdir -p $out/share/bin
-        mv $out/bin/${baseName} $out/share/bin
-        makeWrapper $out/share/bin/${baseName} $out/bin/${baseName} \
-            --set SDL_SOUNDFONTS ${soundfont-fluid.outPath}/share/soundfonts/FluidR3_GM2-2.sf2
-    '';
+  postInstall = ''
+    mkdir -p $out/share/bin
+    mv $out/bin/${baseName} $out/share/bin
+    makeWrapper $out/share/bin/${baseName} $out/bin/${baseName} \
+      --set SDL_SOUNDFONTS ${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2
+  '';
 
-    meta = with lib; {
-        description = "Open source clone of Theme Hospital";
-        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
-        homepage = "https://github.com/CorsixTH/CorsixTH";
-        maintainers = with maintainers; [ alexandre-lavoie ];
-        license = licenses.mit;
-        platforms = platforms.linux;
-    };
+  meta = with lib; {
+    description = "Open source clone of Theme Hospital";
+    longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+    homepage = "https://github.com/CorsixTH/CorsixTH";
+    maintainers = with maintainers; [ alexandre-lavoie ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
 }
diff --git a/pkgs/games/corsix-th/default.nix b/pkgs/games/corsix-th/default.nix
index 325511d25669..d730aee09f44 100644
--- a/pkgs/games/corsix-th/default.nix
+++ b/pkgs/games/corsix-th/default.nix
@@ -1,17 +1,17 @@
-{ fetchFromGitHub, lib, newScope, audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false, buildAnimView ? true, buildLevelEdit ? true }:
+{ fetchFromGitHub, lib, newScope, audioSupport ? true, movieSupport ? true, freetypeSupport ? true, buildDocs ? false, enableUnitTests ? false }:
 
 let
-    baseName = "corsix-th";
-    version = "0.64";
-    githubSource = fetchFromGitHub {
-        owner = "CorsixTH";
-        repo = "CorsixTH";
-        rev = "8741d41eb5de865c633e023bcb512b779c131c5e";
-        sha256 = "0chh9cv2kdc39sr0x8hclcyzd8dz2y6grgagqzkvr7j570wa5cqh";
-    };
+  baseName = "corsix-th";
+  version = "0.64";
+  githubSource = fetchFromGitHub {
+    owner = "CorsixTH";
+    repo = "CorsixTH";
+    rev = "v${version}";
+    sha256 = "0chh9cv2kdc39sr0x8hclcyzd8dz2y6grgagqzkvr7j570wa5cqh";
+  };
 in
 lib.makeScope newScope (self: with self; {
-    corsix-th = callPackage ./corsix-th.nix { inherit baseName; inherit version; inherit githubSource; inherit audioSupport; inherit movieSupport; inherit freetypeSupport; inherit buildDocs; inherit enableUnitTests; };
-    # anim-view = if buildAnimView then callPackage ./anim-view.nix { inherit baseName; inherit version; inherit githubSource; } else null;
-    level-edit = if buildLevelEdit then callPackage ./level-edit.nix { inherit baseName; inherit version; inherit githubSource; } else null;
+  corsix-th = callPackage ./corsix-th.nix { inherit baseName version githubSource audioSupport movieSupport freetypeSupport buildDocs enableUnitTests; };
+  # anim-view = callPackage ./anim-view.nix { inherit baseName version githubSource; };
+  level-edit = callPackage ./level-edit.nix { inherit baseName version githubSource; };
 })
diff --git a/pkgs/games/corsix-th/level-edit.nix b/pkgs/games/corsix-th/level-edit.nix
index 26898219ca82..50046bc7c2d4 100644
--- a/pkgs/games/corsix-th/level-edit.nix
+++ b/pkgs/games/corsix-th/level-edit.nix
@@ -1,40 +1,38 @@
 { baseName ? "corsixth", version ? "trunk", stdenv, lib, githubSource, openjdk11, makeWrapper, ant }:
 
-with lib;
-
 stdenv.mkDerivation rec {
-    inherit version;
+  inherit version;
 
-    pname = "${baseName}-leveledit";
+  pname = "${baseName}-leveledit";
 
-    src = "${githubSource}/LevelEdit";
+  src = "${githubSource}/LevelEdit";
 
-    nativeBuildInputs = [
-        openjdk11
-        makeWrapper
-        ant
-    ];
+  nativeBuildInputs = [
+    openjdk11
+    makeWrapper
+    ant
+  ];
 
-    buildPhase = ''
-        ant init compile dist
-    '';
+  buildPhase = ''
+    ant init compile dist
+  '';
 
-    installPhase = ''
-        mkdir -p $out/bin $out/share/java
+  installPhase = ''
+    mkdir -p $out/bin $out/share/java
 
-        cp dist/LevelEdit.jar $out/share/java
+    cp dist/LevelEdit.jar $out/share/java
 
-        makeWrapper ${openjdk11}/bin/java $out/bin/${pname} \
-            --add-flags "-jar $out/share/java/LevelEdit.jar" \
-            --prefix PATH : "$wrappedPath"
-    '';
+    makeWrapper ${openjdk11}/bin/java $out/bin/${pname} \
+      --add-flags "-jar $out/share/java/LevelEdit.jar" \
+      --prefix PATH : "$wrappedPath"
+  '';
 
-    meta = with lib; {
-        description = "Open source clone of Theme Hospital";
-        longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
-        homepage = "https://github.com/CorsixTH/CorsixTH";
-        maintainers = with maintainers; [ alexandre-lavoie ];
-        license = licenses.mit;
-        platforms = platforms.linux;
-    };
+  meta = with lib; {
+    description = "Open source clone of Theme Hospital";
+    longDescription = "A reimplementation of the 1997 Bullfrog business sim Theme Hospital. As well as faithfully recreating the original, CorsixTH adds support for modern operating systems (Windows, macOS, Linux and BSD), high resolutions and much more.";
+    homepage = "https://github.com/CorsixTH/CorsixTH";
+    maintainers = with maintainers; [ alexandre-lavoie ];
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
 }

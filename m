From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dosbox-staging: munt is now libmt32emu
Date: Tue, 01 Feb 2022 16:32:48 +0000
Message-ID: <157718.patch.31b7fe92c030@nixpkgs.nixlore.dev>
In-Reply-To: <157718@nixpkgs.nixlore.dev>
References: <157718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157718/commits/31b7fe92c030b3843d51d13225f1d384d23bb818
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/emulators/dosbox-staging/default.nix | 60 +++++++++++++++----
 1 file changed, 47 insertions(+), 13 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 3322c43a0c54..05c970507b2a 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -1,6 +1,21 @@
-{ lib, fetchFromGitHub, stdenv
-, gtest, makeWrapper, meson, ninja, pkg-config
-, alsa-lib, fluidsynth, libGL, libGLU, libogg, libpng, munt, opusfile, SDL2, SDL2_net
+{ lib
+, stdenv
+, fetchFromGitHub
+, SDL2
+, SDL2_net
+, alsa-lib
+, fluidsynth
+, gtest
+, libGL
+, libGLU
+, libogg
+, libpng
+, makeWrapper
+, meson
+, libmt32emu
+, ninja
+, opusfile
+, pkg-config
 }:
 
 stdenv.mkDerivation rec {
@@ -14,34 +29,53 @@ stdenv.mkDerivation rec {
     sha256 = "07jwmmm1bhfxavlhl854cj8l5iy5hqx5hpwkkjbcwqg7yh9jfs2x";
   };
 
-  nativeBuildInputs = [ gtest makeWrapper meson ninja pkg-config ];
-  buildInputs = [ alsa-lib fluidsynth libGL libGLU libogg libpng munt opusfile SDL2 SDL2_net ];
+  nativeBuildInputs = [
+    gtest
+    makeWrapper
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_net
+    alsa-lib
+    fluidsynth
+    libGL
+    libGLU
+    libmt32emu
+    libogg
+    libpng
+    opusfile
+  ];
 
   hardeningDisable = [ "format" ];
 
   mesonFlags = [
     "--buildtype=release"
-    "-Ddefault_library=static"
     "-Db_asneeded=true"
-    "-Dtry_static_libs=png"
+    "-Ddefault_library=static"
     "-Dfluidsynth:enable-floats=true"
     "-Dfluidsynth:try-static-deps=true"
+    "-Dtry_static_libs=png"
   ];
 
   postFixup = ''
-    # Rename binary, add a wrapper, and copy manual to avoid conflict with vanilla dosbox.
-    # Doing it this way allows us to work with frontends and launchers that expect the
-    # binary to be named dosbox, but get out of the way of vanilla dosbox if the user
-    # desires to install that as well.
+    # Rename binary, add a wrapper, and copy manual to avoid conflict with
+    # vanilla dosbox. Doing it this way allows us to work with frontends and
+    # launchers that expect the binary to be named dosbox, but get out of the
+    # way of vanilla dosbox if the user desires to install that as well.
+
     mv $out/bin/dosbox $out/bin/${pname}
     makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
     cp $out/share/man/man1/dosbox.1.gz $out/share/man/man1/${pname}.1.gz
   '';
 
   meta = with lib; {
-    description = "A modernized DOS emulator";
     homepage = "https://dosbox-staging.github.io/";
-    license = licenses.gpl2;
+    description = "A modernized DOS emulator";
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ joshuafern ];
     platforms = platforms.unix;
     priority = 101;

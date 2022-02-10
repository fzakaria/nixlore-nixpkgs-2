From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dosbox-staging: 0.77.1 -> 0.78.1
Date: Thu, 10 Feb 2022 03:26:07 +0000
Message-ID: <158875.patch.038338b1dde4@nixpkgs.nixlore.dev>
In-Reply-To: <158875@nixpkgs.nixlore.dev>
References: <158875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158875/commits/038338b1dde47a086b2498dbf30416681e45bf3b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/emulators/dosbox-staging/default.nix | 57 ++++++++++++++-----
 1 file changed, 43 insertions(+), 14 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox-staging/default.nix b/pkgs/misc/emulators/dosbox-staging/default.nix
index 05c970507b2a..438849e7fd8a 100644
--- a/pkgs/misc/emulators/dosbox-staging/default.nix
+++ b/pkgs/misc/emulators/dosbox-staging/default.nix
@@ -4,32 +4,40 @@
 , SDL2
 , SDL2_net
 , alsa-lib
+, copyDesktopItems
 , fluidsynth
 , gtest
 , libGL
 , libGLU
 , libogg
 , libpng
+, libslirp
+, makeDesktopItem
 , makeWrapper
 , meson
 , libmt32emu
 , ninja
 , opusfile
 , pkg-config
+, libpulseaudio
+, glib
+, libjack2
+, libsndfile
 }:
 
 stdenv.mkDerivation rec {
   pname = "dosbox-staging";
-  version = "0.77.1";
+  version = "0.78.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "07jwmmm1bhfxavlhl854cj8l5iy5hqx5hpwkkjbcwqg7yh9jfs2x";
+    hash = "sha256-gozFZcJorZtbEK0joksig6qWmAMy03hmBHiyJMONfpk=";
   };
 
   nativeBuildInputs = [
+    copyDesktopItems
     gtest
     makeWrapper
     meson
@@ -42,42 +50,63 @@ stdenv.mkDerivation rec {
     SDL2_net
     alsa-lib
     fluidsynth
+    glib
     libGL
     libGLU
+    libjack2
     libmt32emu
     libogg
     libpng
+    libpulseaudio
+    libslirp
+    libsndfile
     opusfile
   ];
 
-  hardeningDisable = [ "format" ];
+   NIX_CFLAGS_COMPILE = [
+     "-I${SDL2_net}/include/SDL2"
+   ];
 
-  mesonFlags = [
-    "--buildtype=release"
-    "-Db_asneeded=true"
-    "-Ddefault_library=static"
-    "-Dfluidsynth:enable-floats=true"
-    "-Dfluidsynth:try-static-deps=true"
-    "-Dtry_static_libs=png"
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dosbox-staging";
+      exec = "dosbox-staging";
+      icon = "dosbox-staging";
+      comment = "x86 dos emulator enhanced";
+      desktopName = "DosBox-Staging";
+      genericName = "DOS emulator";
+      categories = "Emulator;Game;";
+    })
   ];
 
   postFixup = ''
     # Rename binary, add a wrapper, and copy manual to avoid conflict with
-    # vanilla dosbox. Doing it this way allows us to work with frontends and
+    # original dosbox. Doing it this way allows us to work with frontends and
     # launchers that expect the binary to be named dosbox, but get out of the
     # way of vanilla dosbox if the user desires to install that as well.
-
     mv $out/bin/dosbox $out/bin/${pname}
     makeWrapper $out/bin/dosbox-staging $out/bin/dosbox
-    cp $out/share/man/man1/dosbox.1.gz $out/share/man/man1/${pname}.1.gz
+
+    # Create a symlink to dosbox manual instead of merely copying it
+    pushd $out/share/man/man1/
+    mv dosbox.1.gz ${pname}.1.gz
+    ln -s ${pname}.1.gz dosbox.1.gz
+    popd
   '';
 
   meta = with lib; {
     homepage = "https://dosbox-staging.github.io/";
     description = "A modernized DOS emulator";
+    longDescription = ''
+      DOSBox Staging is an attempt to revitalize DOSBox's development
+      process. It's not a rewrite, but a continuation and improvement on the
+      existing DOSBox codebase while leveraging modern development tools and
+      practices.
+    '';
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ joshuafern ];
+    maintainers = with maintainers; [ joshuafern AndersonTorres ];
     platforms = platforms.unix;
     priority = 101;
   };
 }
+# TODO: report upstream about not finding SDL2_net

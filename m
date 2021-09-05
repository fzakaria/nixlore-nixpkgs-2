From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDl2_mixer: fix MIDI playback by adding timidity paths
Date: Sun, 05 Sep 2021 14:02:02 +0000
Message-ID: <136788.patch.f11d1d91cb73@nixpkgs.nixlore.dev>
In-Reply-To: <136788@nixpkgs.nixlore.dev>
References: <136788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136788/commits/f11d1d91cb734a51e1138c6a8f71a0158dd1fa59
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed on fheroes2 package: before the change fheroes2 was not able to
play MIDI samples and complained as:
    PlayMusic:  music parameter was NULL

It happens because default search paths for 'timidity.cfg'
did not include any of nixos's paths in 'timidity/options.h':

    getenv("TIMIDITY_CFG")
    "."
    #define DEFAULT_PATH    "/etc/timidity"
    #define DEFAULT_PATH1   "/usr/share/timidity"
    #define DEFAULT_PATH2   "/usr/local/share/timidity"
    #define DEFAULT_PATH3   "/usr/local/lib/timidity"

As a result even with globally installed timidity MIDI can't be played.
abuse package also has the same problem and works it around by changing
directory to local copy of 'timidity.cfg':

    # The timidity bundled into SDL_mixer looks in . and in several global places
    # like /etc for its configuration file.
    cd @out@/etc
    exec @out@/bin/.abuse-bin "$@"

The change fixes SDL2_mixer by changing "/usr/share/timidity" path
to nix's timidity store path. Tested on fheroes2 with MIDI files.
---
 pkgs/development/libraries/SDL2_mixer/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/SDL2_mixer/default.nix b/pkgs/development/libraries/SDL2_mixer/default.nix
index 7e1d097ba5cb..2d1ef9853819 100644
--- a/pkgs/development/libraries/SDL2_mixer/default.nix
+++ b/pkgs/development/libraries/SDL2_mixer/default.nix
@@ -13,6 +13,7 @@
 , mpg123
 , opusfile
 , smpeg2
+, timidity
 }:
 
 stdenv.mkDerivation rec {
@@ -42,8 +43,16 @@ stdenv.mkDerivation rec {
     mpg123
     opusfile
     smpeg2
+    # MIDI patterns
+    timidity
   ];
 
+  # fix default path to timidity.cfg so MIDI files could be played
+  postPatch = ''
+    substituteInPlace timidity/options.h \
+      --replace "/usr/share/timidity" "${timidity}/share/timidity"
+  '';
+
   configureFlags = [
     "--disable-music-ogg-shared"
     "--disable-music-flac-shared"

From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audacious: add support for GTK2
Date: Mon, 17 Jan 2022 17:10:18 +0000
Message-ID: <155396.patch.35e6cd5fc3f6@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396/commits/35e6cd5fc3f6f18f04a56e434e76721b50d709af
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is behind a `enableGTK` parameter and also changes audaciousQt5
derivation to be a pure Qt5 derivation.

Also set enableParallelBuilding to true to improve build times.
---
 pkgs/applications/audio/audacious/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix               | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/audacious/default.nix b/pkgs/applications/audio/audacious/default.nix
index 7cd22d258315..020d65a6ea9e 100644
--- a/pkgs/applications/audio/audacious/default.nix
+++ b/pkgs/applications/audio/audacious/default.nix
@@ -6,7 +6,8 @@
   libcddb, libcdio, libcdio-paranoia, libcue, libjack2, libmad, libmms, libmodplug,
   libmowgli, libnotify, libogg, libpulseaudio, libsamplerate, libsidplayfp,
   libsndfile, libvorbis, libxml2, lirc, mpg123, neon, qtmultimedia, soxr,
-  wavpack, libopenmpt
+  wavpack, libopenmpt,
+  enableGTK ? false, gtk2,
 }:
 
 mkDerivation rec {
@@ -34,9 +35,11 @@ mkDerivation rec {
     libnotify libogg libpulseaudio libsamplerate libsidplayfp libsndfile
     libvorbis libxml2 lirc mpg123 neon qtmultimedia soxr wavpack
     libopenmpt
-  ];
+  ] ++ lib.optionals enableGTK [ gtk2 ];
 
-  configureFlags = [ "--disable-gtk" ];
+  configureFlags = lib.optionals (!enableGTK) [ "--disable-gtk" ];
+
+  enableParallelBuilding = true;
 
   # Here we build both audacious and audacious-plugins in one
   # derivation, since they really expect to be in the same prefix.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31bc3a342387..3bab0c54ddf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24333,8 +24333,8 @@ with pkgs;
 
   aucatctl = callPackage ../applications/audio/aucatctl { };
 
-  audacious = libsForQt5.callPackage ../applications/audio/audacious { };
-  audaciousQt5 = audacious;
+  audacious = libsForQt5.callPackage ../applications/audio/audacious { enableGTK = true; };
+  audaciousQt5 = libsForQt5.callPackage ../applications/audio/audacious { };
 
   audacity-gtk2 = callPackage ../applications/audio/audacity { wxGTK = wxGTK31-gtk2; };
   audacity-gtk3 = callPackage ../applications/audio/audacity { wxGTK = wxGTK31-gtk3; };

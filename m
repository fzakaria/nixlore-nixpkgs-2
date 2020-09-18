From: "wucke13" <wucke13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tizonia-openmax-il: init at 0.22.0
Date: Fri, 18 Sep 2020 14:49:52 +0000
Message-ID: <98217.patch.19c7fc277d6d@nixpkgs.nixlore.dev>
In-Reply-To: <98217@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217/commits/19c7fc277d6d691643782f1c65fd0c8b91a27fc2
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tizonia-openmax-il/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/audio/tizonia-openmax-il/default.nix

diff --git a/pkgs/applications/audio/tizonia-openmax-il/default.nix b/pkgs/applications/audio/tizonia-openmax-il/default.nix
new file mode 100644
index 000000000000..1afa44e3b6ff
--- /dev/null
+++ b/pkgs/applications/audio/tizonia-openmax-il/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, meson, ninja, pkg-config, which, makeWrapper
+, SDL, bash-completion , boost, curl, dbus, faad2, flac, lame, libev
+, libfishsound, libmad , libmediainfo, liboggz, libopus, libpulseaudio
+, libsndfile, libspotify , libuuid, libvpx, libzen, log4c, mpg123, opusfile
+, python3, sqlite, taglib
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tizonia-openmax-il";
+  version = "0.22.0";
+
+  src = fetchFromGitHub {
+    owner = "tizonia";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "059iml5l9d7izhvci1f6piwbprzfrk12315pkifhyzbyxcd5fny9";
+  };
+
+  preConfigure = ''
+    export BOOST_INCLUDEDIR="${stdenv.lib.getDev boost}/include";
+    export BOOST_LIBRARYDIR="${stdenv.lib.getLib boost}/lib";
+  '';
+
+  prePatch = ''
+    substituteInPlace player/src/tizplayapp.cpp \
+      --replace '"/etc/tizonia/tizonia.conf"' "\"$out/etc/tizonia/tizonia.conf\""
+  '';
+
+  mesonFlags = [ "-Dbashcompletiondir=${placeholder "out"}/share/bash-completion" ];
+
+  nativeBuildInputs = [ meson ninja pkg-config which ];
+
+  buildInputs = [
+    SDL bash-completion boost curl.dev dbus.dev faad2 flac.dev lame libev
+    libfishsound libmad libmediainfo liboggz libopus libpulseaudio.dev
+    libsndfile libspotify libuuid.dev libvpx libzen log4c mpg123 opusfile
+    python3 sqlite.dev taglib
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Command-line streaming music client/server for Linux";
+    longDescription = ''
+      Includes support for Spotify (Premium), Google Play Music (free and paid
+      tiers), YouTube, SoundCloud, TuneIn and iHeart Internet Radio
+      directories, Plex servers and Chromecast devices.
+    '';
+    homepage = "https://tizonia.org/";
+    license = licenses.lgpl3;
+    maintainers = [ maintainers.wucke13 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5899839b1657..397fc06bca4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23489,6 +23489,10 @@ in
 
   tixati = callPackage ../applications/networking/p2p/tixati { };
 
+  tizonia-openmax-il = callPackage ../applications/audio/tizonia-openmax-il {
+    boost = python3.pkgs.boost.override { enablePython = true; };
+  };
+
   tkcvs = callPackage ../applications/version-management/tkcvs { };
 
   tla = callPackage ../applications/version-management/arch { };

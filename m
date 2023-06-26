From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] [wip] tde.arts: init
Date: Mon, 26 Jun 2023 15:11:25 +0000
Message-ID: <239953.patch.bb1682ab6591@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/bb1682ab6591e3db066615bc8d496e9bd074aec4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/tde/arts/default.nix | 69 ++++++++++++++++++++++++++++++
 pkgs/desktops/tde/default.nix      |  1 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/desktops/tde/arts/default.nix

diff --git a/pkgs/desktops/tde/arts/default.nix b/pkgs/desktops/tde/arts/default.nix
new file mode 100644
index 000000000000..703cdea4f481
--- /dev/null
+++ b/pkgs/desktops/tde/arts/default.nix
@@ -0,0 +1,69 @@
+{ lib
+, stdenv
+, tde
+, alsa-lib
+, audiofile
+, cmake
+, glib
+, jack2
+, lame
+, libmad
+, libmp3splt
+, libogg
+, libtool
+, libvorbis
+, mpd
+, pcre
+, pkg-config
+, vorbis-tools
+
+, alsaSupport ? stdenv.isLinux
+, audiofileSupport ? true
+, jack2Support ? true
+, lameSupport ? true
+, libmadSupport ? true
+, libmp3spltSupport ? true
+, mpdSupport ? true
+, vorbisSupport ? true
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit (tde.mkTDEComponent tde.sources.arts)
+    pname version src;
+
+  nativeBuildInputs = [
+    cmake
+    libtool
+    pkg-config
+    tde.tde-cmake
+  ];
+
+  buildInputs = [
+    tde.tqtinterface
+    glib
+    libogg
+    libvorbis
+    pcre
+  ]
+  ++ lib.optional alsaSupport alsa-lib
+  ++ lib.optional audiofileSupport audiofile
+  ++ lib.optional jack2Support jack2
+  ++ lib.optional lameSupport lame
+  ++ lib.optional libmadSupport libmad
+  ++ lib.optional libmp3spltSupport libmp3splt
+  ++ lib.optional mpdSupport mpd
+  ++ lib.optional vorbisSupport vorbis-tools
+  ;
+
+  cmakeFlags = [
+    (lib.cmakeBool "WITH_ALSA" alsaSupport)
+    (lib.cmakeBool "WITH_AUDIOFILE" audiofileSupport)
+    (lib.cmakeBool "WITH_ESOUND" false)
+    (lib.cmakeBool "WITH_LIBJACK" jack2Support)
+    (lib.cmakeBool "WITH_MAD" libmadSupport)
+    (lib.cmakeBool "WITH_SNDIO" false)
+    (lib.cmakeBool "WITH_VORBIS" vorbisSupport)
+  ];
+
+  meta = (tde.mkTDEComponent tde.sources.arts).meta;
+})
diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
index 9d026a7629e0..143708b0ea62 100644
--- a/pkgs/desktops/tde/default.nix
+++ b/pkgs/desktops/tde/default.nix
@@ -19,6 +19,7 @@ in {
 
   # Components
 
+  arts = callPackage ./arts { };
   tde-cmake = callPackage ./tde-cmake { };
   tqt3 = callPackage ./tqt3 { };
   tqtinterface = callPackage ./tqtinterface { };

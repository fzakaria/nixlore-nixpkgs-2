From: "dan4ik" <6057430gu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] removing recent changes
Date: Sat, 26 Jun 2021 02:56:32 +0000
Message-ID: <128164.patch.b216a3a73310@nixpkgs.nixlore.dev>
In-Reply-To: <128164@nixpkgs.nixlore.dev>
References: <128164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128164/commits/b216a3a7331060a89bb385ab4e3c6db03ced43c9
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/tonelib-jam/default.nix             | 60 -------------------
 .../audio/tonelib-zoom/default.nix            | 48 ---------------
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 112 deletions(-)
 delete mode 100644 pkgs/applications/audio/tonelib-jam/default.nix
 delete mode 100644 pkgs/applications/audio/tonelib-zoom/default.nix

diff --git a/pkgs/applications/audio/tonelib-jam/default.nix b/pkgs/applications/audio/tonelib-jam/default.nix
deleted file mode 100644
index c58023d6a4bd..000000000000
--- a/pkgs/applications/audio/tonelib-jam/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ stdenv
-, dpkg
-, lib
-, autoPatchelfHook
-, fetchurl
-, gtk3
-, glib
-, desktop-file-utils
-, alsa-lib
-, libjack2
-, harfbuzz
-, fribidi
-, pango
-, freetype
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tonelib-jam";
-  version = "4.6.6";
-
-  src = fetchurl {
-    url = "https://www.tonelib.net/download/0509/ToneLib-Jam-amd64.deb";
-    sha256 = "sha256-cizIQgO35CQSLme/LKQqP+WzB/jCTk+fS5Z+EtF7wnQ=";
-  };
-
-  buildInputs = [
-    dpkg
-    gtk3
-    glib
-    desktop-file-utils
-    alsa-lib
-    libjack2
-    harfbuzz
-    fribidi
-    pango
-    freetype
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  unpackPhase = ''
-    mkdir -p $TMP/ $out/
-    dpkg -x $src $TMP
-  '';
-
-  installPhase = ''
-    cp -R $TMP/usr/* $out/
-    mv $out/bin/ToneLib-Jam $out/bin/tonelib-jam
-  '';
-
-  meta = with lib; {
-    description = "ToneLib Jam – the learning and practice software for guitar players";
-    homepage = "https://tonelib.net/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/audio/tonelib-zoom/default.nix b/pkgs/applications/audio/tonelib-zoom/default.nix
deleted file mode 100644
index 94ef3037a7c2..000000000000
--- a/pkgs/applications/audio/tonelib-zoom/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ stdenv
-, dpkg
-, lib
-, autoPatchelfHook
-, fetchurl
-, webkitgtk
-, libjack2
-, alsa-lib
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tonelib-zoom";
-  version = "4.3.1";
-
-  src = fetchurl {
-    url = "https://www.tonelib.net/download/0129/ToneLib-Zoom-amd64.deb";
-    sha256 = "sha256-4q2vM0/q7o/FracnO2xxnr27opqfVQoN7fsqTD9Tr/c=";
-  };
-
-  buildInputs = [
-    dpkg
-    webkitgtk
-    libjack2
-    alsa-lib
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-  ];
-
-  unpackPhase = ''
-    mkdir -p $TMP/ $out/
-    dpkg -x $src $TMP
-  '';
-
-  installPhase = ''
-    cp -R $TMP/usr/* $out/
-    mv $out/bin/ToneLib-Zoom $out/bin/tonelib-zoom
-  '';
-
-  meta = with lib; {
-    description = "ToneLib Zoom – change and save all the settings in your Zoom(r) guitar pedal";
-    homepage = "https://tonelib.net/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ dan4ik605743 ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c78c9b555a99..7cb7d00ea09a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27180,10 +27180,6 @@ in
 
   tonelib-gfx = callPackage ../applications/audio/tonelib-gfx { };
 
-  tonelib-jam = callPackage ../applications/audio/tonelib-jam { };
-
-  tonelib-zoom = callPackage ../applications/audio/tonelib-zoom { };
-
   tony = libsForQt514.callPackage ../applications/audio/tony { };
 
   toot = callPackage ../applications/misc/toot { };

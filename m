From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] shuriken: init at 0.5.2
Date: Fri, 17 Feb 2023 18:08:48 +0000
Message-ID: <216837.patch.f67e97e5bf9d@nixpkgs.nixlore.dev>
In-Reply-To: <216837@nixpkgs.nixlore.dev>
References: <216837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216837/commits/f67e97e5bf9d59e1c3a79c50e58f0b07598d29a8
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/shuriken/default.nix | 68 ++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/applications/audio/shuriken/default.nix

diff --git a/pkgs/applications/audio/shuriken/default.nix b/pkgs/applications/audio/shuriken/default.nix
new file mode 100644
index 000000000000..91bb4ff69a0d
--- /dev/null
+++ b/pkgs/applications/audio/shuriken/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, pkgs
+, fetchFromGitHub
+, pkg-config
+, alsa-lib
+, aubio
+, libjack2
+, liblo
+, libsamplerate
+, libsndfile
+, qmake
+, qtbase
+, qttools
+, rtaudio
+, rubberband
+, wrapQtAppsHook
+, mkDerivation
+}:
+
+mkDerivation rec {
+  pname = "shuriken";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "rock-hopper";
+    repo = "shuriken";
+    rev = "v${version}";
+    hash = "sha256-WpQ1XV/HLYuNj6Fgxmav8fg9i3oOjz1NipE7cL+Bedc=";
+  };
+
+  nativeBuildInputs = [
+    aubio
+    libjack2
+    liblo
+    libsamplerate
+    libsndfile
+    pkg-config
+    qmake
+    qttools
+    rubberband
+  ];
+
+  buildInputs = [
+    alsa-lib
+    qtbase
+  ];
+
+  builder = pkgs.writeShellScript "builder.sh" ''
+    source ${stdenv}/setup
+    cp -a ${src} "$out"
+    (
+    cd "$out"
+    chmod --recursive u+w .
+    echo yes | bash build
+    INSTALL_ROOT=$out make install
+    )
+  '';
+
+  meta = with lib;
+    {
+      description = "Shuriken is an open source beat slicer which harnesses the power of aubio's onset detection algorithms and Rubber Band's time stretching capabilities. A simple Qt interface makes it easy to slice up drum loops, assign individual drum hits to MIDI keys, and change the tempo of loops in real-time. The JUCE library takes care of handling audio and MIDI behind the scenes.";
+      homepage = "https://github.com/rock-hopper/shuriken";
+      license = licenses.gpl2;
+      platforms = platforms.linux;
+      maintainers = with lib.maintainers; [ andrewb ];
+    };
+}

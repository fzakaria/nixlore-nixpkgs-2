From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/47] deepin.deepin-screen-recorder: init at 5.8.0.11
Date: Tue, 07 Jul 2020 19:36:03 +0000
Message-ID: <92625.patch.7344f2911e37@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/7344f2911e3715ba97175ab2b788128b2e272453
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/deepin-screen-recorder/default.nix | 68 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/desktops/deepin/deepin-screen-recorder/default.nix

diff --git a/pkgs/desktops/deepin/deepin-screen-recorder/default.nix b/pkgs/desktops/deepin/deepin-screen-recorder/default.nix
new file mode 100644
index 000000000000..a6ade4cd35c2
--- /dev/null
+++ b/pkgs/desktops/deepin/deepin-screen-recorder/default.nix
@@ -0,0 +1,68 @@
+{ stdenv
+, mkDerivation
+, fetchFromGitHub
+, pkg-config
+, qmake
+, dde-qt-dbus-factory
+, dtkcore
+, dtkgui
+, dtkwidget
+, libXtst
+, libxcb
+, procps
+, qtmultimedia
+, qttools
+, qtx11extras
+, deepin
+}:
+
+mkDerivation rec {
+  pname = "deepin-screen-recorder";
+  version = "5.8.0.11";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "1wn6qf8mf4bmr37psf63nbfh6d3v57vyqrmj50mil9cpsypcynah";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    pkg-config
+    qttools
+    deepin.setupHook
+  ];
+
+  buildInputs = [
+    dde-qt-dbus-factory
+    dtkcore
+    dtkgui
+    dtkwidget
+    libXtst
+    libxcb
+    procps
+    qtmultimedia
+    qtx11extras
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths
+    fixPath $out /etc screen_shot_recorder.pro
+    fixPath $out /usr screen_shot_recorder.pro
+  '';
+
+  postFixup = ''
+    searchHardCodedPaths $out
+  '';
+
+  passthru.updateScript = deepin.updateScript { inherit pname version src; };
+
+  meta = with stdenv.lib; {
+    description = "Calendar for Deepin Desktop Environment";
+    homepage = "https://github.com/linuxdeepin/deepin-screen-recorder";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index db75e9d89ed7..41d7901d3492 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -35,6 +35,7 @@ let
     deepin-image-viewer = callPackage ./deepin-image-viewer { };
     deepin-menu = callPackage ./deepin-menu { };
     deepin-movie-reborn = callPackage ./deepin-movie-reborn { };
+    deepin-screen-recorder = callPackage ./deepin-screen-recorder { };
     deepin-shortcut-viewer = callPackage ./deepin-shortcut-viewer { };
     deepin-sound-theme = callPackage ./deepin-sound-theme { };
     deepin-terminal = callPackage ./deepin-terminal {

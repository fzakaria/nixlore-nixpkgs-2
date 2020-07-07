From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/47] deepin.dtkgui: init at 5.2.2.1
Date: Tue, 07 Jul 2020 19:36:08 +0000
Message-ID: <92625.patch.66dc7441ac0c@nixpkgs.nixlore.dev>
In-Reply-To: <92625@nixpkgs.nixlore.dev>
References: <92625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92625/commits/66dc7441ac0ceb171cae90b3c30e4e22c31548ae
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix        |  1 +
 pkgs/desktops/deepin/dtkgui/default.nix | 65 +++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/desktops/deepin/dtkgui/default.nix

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 41d7901d3492..1bd4ffbf61ab 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -46,6 +46,7 @@ let
     disomaster = callPackage ./disomaster { };
     dpa-ext-gnomekeyring = callPackage ./dpa-ext-gnomekeyring { };
     dtkcore = callPackage ./dtkcore { };
+    dtkgui = callPackage ./dtkgui { };
     dtkwidget = callPackage ./dtkwidget { };
     dtkwm = callPackage ./dtkwm { };
     gio-qt = callPackage ./gio-qt { };
diff --git a/pkgs/desktops/deepin/dtkgui/default.nix b/pkgs/desktops/deepin/dtkgui/default.nix
new file mode 100644
index 000000000000..c59c34c10515
--- /dev/null
+++ b/pkgs/desktops/deepin/dtkgui/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, mkDerivation
+, fetchFromGitHub
+, pkg-config
+, qmake
+, dtkcore
+, librsvg
+, qtx11extras
+, deepin
+}:
+
+mkDerivation rec {
+  pname = "dtkgui";
+  version = "5.2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    sha256 = "0d9f6q4dfl0h3jv36srjyghaj4j0hf28br1xnz0rag6a8qs28ciw";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    qmake
+    deepin.setupHook
+  ];
+
+  buildInputs = [
+    librsvg
+    qtx11extras
+  ];
+
+  propagatedBuildInputs = [
+    dtkcore
+  ];
+
+  qmakeFlags = [
+    "MKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs"
+    "QMAKE_PKGCONFIG_PREFIX=${placeholder "out"}"
+  ];
+
+  postPatch = ''
+    searchHardCodedPaths  # for debugging
+
+    # fix systembusconf path
+    fixPath $out /etc src/src.pro
+  '';
+
+  postFixup = ''
+    wrapQtApp $out/lib/libdtk-*/DGui/bin/deepin-gui-settings
+    wrapQtApp $out/lib/libdtk-*/DGui/bin/taskbar
+    searchHardCodedPaths $out  # for debugging
+  '';
+
+  passthru.updateScript = deepin.updateScript { inherit pname version src; };
+
+  meta = with stdenv.lib; {
+    description = "Gui module for DDE look and feel";
+    homepage = "https://github.com/linuxdeepin/dtkgui";
+    license = licenses.lgpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ romildo ];
+  };
+}

From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] microdude: init at 2.3
Date: Wed, 01 Mar 2023 15:08:24 +0000
Message-ID: <219003.patch.29f94580b48e@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003/commits/29f94580b48e83511d2bf0e6feee4c656f1d5ff5
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/microdude/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/applications/audio/microdude/default.nix

diff --git a/pkgs/applications/audio/microdude/default.nix b/pkgs/applications/audio/microdude/default.nix
new file mode 100644
index 000000000000..58dcda96ada2
--- /dev/null
+++ b/pkgs/applications/audio/microdude/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, fetchgit
+, gnumake
+, gtk3
+, setproctitle
+, python-rtmidi
+, python3Packages
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "microdude";
+  version = "2.3";
+
+  src = fetchgit {
+    url = "https://github.com/dagargo/microdude";
+    rev = "2.3";
+    sha256 = "sha256-t3P6JMu//agRcLNtvcXki70kqlc4ed0P/oLYIL/2DcE=";
+  };
+
+  nativeBuildInputs = [
+    gtk3
+  ];
+
+  buildInputs = [
+    python-rtmidi
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    mido
+    pygobject3
+    setproctitle
+    setuptools
+  ];
+
+  postInstall = ''
+    substituteInPlace Makefile \
+      --replace "python3 setup.py install" "" \
+      --replace gtk-update-icon-cache "gtk-update-icon-cache --ignore-theme-index" \
+      --replace '/usr/share/$$locale' $out/share/locale
+    make \
+      ICON_THEME_DIR=$out/share/icons \
+      BINDIR=$out/bin \
+      DESKTOP_FILES_DIR=$out/share/applications \
+      install
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/dagargo/microdude";
+    description = "Editor for Arturia MicroBrute";
+    longDescription = ''
+      MicroDude is an editor for Arturia MicroBrute. It offers all the
+      functionality of Arturia MicroBrute Connection but the firmware upload
+      and the factory patterns reset.
+    '';
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ andrewb ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b66b782afc5..ef833928334b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30406,6 +30406,8 @@ with pkgs;
 
   meerk40t-camera = callPackage ../applications/misc/meerk40t/camera.nix { };
 
+  microdude = python3Packages.callPackage ../applications/audio/microdude { };
+
   musikcube = callPackage ../applications/audio/musikcube {
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreAudio SystemConfiguration;
   };

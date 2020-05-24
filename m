From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/36] phosh: init at 0.3.0
Date: Sun, 24 May 2020 10:51:40 +0000
Message-ID: <88767.patch.f16e7a83850f@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/f16e7a83850facbec65a60eb980e97798f7bbcb4
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/phosh/default.nix         | 147 ++++++++++++++++++
 .../window-managers/phosh/fix-paths.patch     |  10 ++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 159 insertions(+)
 create mode 100644 pkgs/applications/window-managers/phosh/default.nix
 create mode 100644 pkgs/applications/window-managers/phosh/fix-paths.patch

diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
new file mode 100644
index 000000000000..28885ab160f5
--- /dev/null
+++ b/pkgs/applications/window-managers/phosh/default.nix
@@ -0,0 +1,147 @@
+{ stdenv
+, pkgs
+, fetchFromGitLab
+, substituteAll
+, meson
+, ninja
+, pkgconfig
+, wrapGAppsHook
+, libhandy
+, pulseaudio
+, glib
+, gtk3
+, gnome3
+, gcr
+, pam
+, upower
+, wayland
+, dbus
+, xvfb_run
+, phoc
+, feedbackd
+, squeekboard
+, networkmanager
+, polkit
+, elogind
+, libsecret
+, git
+, writeText
+, makeWrapper
+}:
+
+let
+  gvc = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "libgnome-volume-control";
+    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
+    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
+  };
+
+  osk_desktop = writeText "sm.puri.OSK0.desktop" ''
+    [Desktop Entry]
+    Type=Application
+    Name=On-screen keyboard
+    Comment=Default on-screen keyboard
+    Exec=${squeekboard}/bin/squeekboard
+    Categories=GNOME;Core;
+    OnlyShowIn=GNOME;
+    NoDisplay=true
+    X-GNOME-Autostart-Phase=Panel
+    X-GNOME-Provides=inputmethod
+    X-GNOME-Autostart-Notify=true
+    X-GNOME-AutoRestart=true
+  '';
+
+in stdenv.mkDerivation rec {
+  pname = "phosh";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "cf51f31039d0781d965e9d57455786e635a0660d";
+    sha256 = "07fw1310y5r3kgcry6ac1j2p4v2lkjy3pwxw2hkaqf67whnsh95i";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      phoc = phoc;
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkgconfig
+  ];
+
+  buildInputs = [
+    phoc
+    libhandy
+    libsecret
+    pulseaudio
+    glib
+    gcr
+    networkmanager
+    elogind
+    polkit
+    gnome3.gnome-control-center
+    gnome3.gnome-desktop
+    gnome3.gnome-session
+    # https://gitlab.alpinelinux.org/alpine/aports/-/issues/11502
+    gnome3.gnome-shell
+    gnome3.mutter
+    gtk3
+    pam
+    upower
+    wayland
+    feedbackd
+  ];
+
+  checkInputs = [
+    dbus
+    xvfb_run
+  ];
+
+  doCheck = true;
+
+  postUnpack = ''
+    rmdir $sourceRoot/subprojects/gvc
+    ln -s ${gvc} $sourceRoot/subprojects/gvc
+  '';
+
+  checkPhase = ''
+    export NO_AT_BRIDGE=1
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+  '';
+
+  postInstall = ''
+    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
+  '';
+
+  postFixup = ''
+    mkdir -p $out/share/wayland-sessions
+    ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions/
+    cp -r ${osk_desktop} $out/share/applications/sm.puri.OSK0.desktop
+    cp -r $out/share/gsettings-schemas/phosh-${version}/glib-2.0/schemas $out/share/glib-2.0/
+  '';
+
+  passthru = {
+    providedSessions = [
+     "sm.puri.Phosh"
+    ];
+  };
+
+  meta = with stdenv.lib; {
+    description = "A pure Wayland shell prototype for GNOME on mobile devices";
+    homepage = https://source.puri.sm/Librem5/phosh;
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ jtojnar ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/window-managers/phosh/fix-paths.patch b/pkgs/applications/window-managers/phosh/fix-paths.patch
new file mode 100644
index 000000000000..153e4dadeb94
--- /dev/null
+++ b/pkgs/applications/window-managers/phosh/fix-paths.patch
@@ -0,0 +1,10 @@
+--- a/data/phosh.in
++++ b/data/phosh.in
+@@ -1,6 +1,6 @@
+ #!/bin/sh
+
+-COMPOSITOR="/usr/bin/phoc"
++COMPOSITOR="@phoc@/bin/phoc"
+ PHOC_INI="@pkgdatadir@/phoc.ini"
+
+ gnome_session_args()
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba15b2d2c65e..e9281e050f90 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5937,6 +5937,8 @@ in
 
   phoc = callPackage ../applications/misc/phoc { };
 
+  phosh = callPackage ../applications/window-managers/phosh { };
+
   pinentry = libsForQt5.callPackage ../tools/security/pinentry {
     libcap = if stdenv.isDarwin then null else libcap;
   };

From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP: pantheon.elementary-calendar: build against libsoup_3
Date: Fri, 05 Aug 2022 13:01:09 +0000
Message-ID: <185252.patch.dfab6d76e5f8@nixpkgs.nixlore.dev>
In-Reply-To: <185252@nixpkgs.nixlore.dev>
References: <185252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185252/commits/dfab6d76e5f8beab72d5d75169ec87ee8b64c956
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apps/elementary-calendar/default.nix      |  48 +++++++-
 ...d-option-for-installation-sysconfdir.patch |  84 +++++++++++++
 .../elementary-calendar/geoclue/default.nix   | 112 ++++++++++++++++++
 3 files changed, 239 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/add-option-for-installation-sysconfdir.patch
 create mode 100644 pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/default.nix

diff --git a/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix b/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
index 1984a6ebbe24..f249e7759d0f 100644
--- a/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
@@ -1,6 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
+, callPackage
 , nix-update-script
 , meson
 , ninja
@@ -11,16 +13,37 @@
 , clutter
 , evolution-data-server
 , folks
-, geoclue2
-, geocode-glib
+, geocode-glib_2
 , granite
 , gtk3
 , libchamplain
 , libgee
 , libhandy
 , libical
+, libsoup_3
 }:
 
+let
+  # As evolution-data-server has been ported to libsoup_3
+  # Everything has to be ported to libsoup_3.
+  #
+  # TODO: I really shouldn't do random overrides.
+  # That's why this is a draft PR.
+  geoclue2' = callPackage ./geoclue { };
+  libchamplain' = libchamplain.overrideAttrs (old: {
+    # https://gitlab.gnome.org/GNOME/libchamplain/-/merge_requests/13
+    patches = (old.patches or [ ]) ++ [
+      (fetchpatch {
+        url = "https://gitlab.gnome.org/GNOME/libchamplain/-/commit/1cbaf3193c2b38e447fbc383d4c455c3dcac6db8.patch";
+        sha256 = "uk38gExnUgeUKwhDsqRU77hGWhJ+8fG5dSiV2MAWLFk=";
+        excludes = [ ".gitlab-ci.yml" ];
+      })
+    ];
+    buildInputs = old.buildInputs ++ [
+      libsoup_3
+    ];
+  });
+in
 stdenv.mkDerivation rec {
   pname = "elementary-calendar";
   version = "6.1.1";
@@ -32,6 +55,20 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-c2c8QNifBDzb0CelB72AIL4G694l6KCSXBjWIHrzZJo=";
   };
 
+  patches = [
+    # https://github.com/elementary/calendar/pull/757
+    (fetchpatch {
+      url = "https://github.com/elementary/calendar/commit/1963d9529686797b7f87ea1a52ed0b269d023de1.patch";
+      sha256 = "n2nj/QvkwoqGAfkfrG/1rOfsrPv3ARifRlA0dOzsTS4=";
+      name = "drop-libecal-1.2-support.patch";
+    })
+    (fetchpatch {
+      url = "https://github.com/elementary/calendar/commit/975a4f971a43e22a7f0ac78b3415f1b3eb9401ab.patch";
+      sha256 = "fnMduqy2KQ1Sxg/p7Jv9CBGvmoe2j0SS6MPPrybngeo=";
+      name = "libsoup-3.0-support.patch";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -44,12 +81,13 @@ stdenv.mkDerivation rec {
   buildInputs = [
     clutter
     evolution-data-server
+    libsoup_3
     folks
-    geoclue2
-    geocode-glib
+    geoclue2'
+    geocode-glib_2
     granite
     gtk3
-    libchamplain
+    libchamplain'
     libgee
     libhandy
     libical
diff --git a/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/add-option-for-installation-sysconfdir.patch b/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..63948ab4fad3
--- /dev/null
+++ b/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,84 @@
+diff --git a/data/meson.build b/data/meson.build
+index c189753..12c10cb 100644
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -7,7 +7,7 @@ if get_option('enable-backend')
+         conf.set('demo_agent', '')
+     endif
+ 
+-    conf_dir = join_paths(sysconfdir, 'geoclue')
++    conf_dir = join_paths(sysconfdir_install, 'geoclue')
+     configure_file(output: 'geoclue.conf',
+                    input: 'geoclue.conf.in',
+                    configuration: conf,
+@@ -16,7 +16,7 @@ if get_option('enable-backend')
+     conf = configuration_data()
+     conf.set('libexecdir', libexecdir)
+     conf.set('dbus_srv_user', get_option('dbus-srv-user'))
+-    conf.set('sysconfdir', sysconfdir)
++    conf.set('sysconfdir', sysconfdir_install)
+ 
+     service_dir = join_paths(datadir, 'dbus-1', 'system-services')
+     configure_file(output: 'org.freedesktop.GeoClue2.service',
+@@ -33,7 +33,7 @@ if get_option('enable-backend')
+     # DBus Service policy file
+     dbus_service_dir = get_option('dbus-sys-dir')
+     if dbus_service_dir == ''
+-        dbus_service_dir = join_paths(sysconfdir, 'dbus-1', 'system.d')
++        dbus_service_dir = join_paths(sysconfdir_install, 'dbus-1', 'system.d')
+     endif
+     configure_file(output: 'org.freedesktop.GeoClue2.conf',
+                    input: 'org.freedesktop.GeoClue2.conf.in',
+diff --git a/demo/meson.build b/demo/meson.build
+index 1427fbe..2623f16 100644
+--- a/demo/meson.build
++++ b/demo/meson.build
+@@ -54,7 +54,7 @@ if get_option('demo-agent')
+                                    install_dir: desktop_dir)
+ 
+     # Also install in the autostart directory.
+-    autostart_dir = join_paths(sysconfdir, 'xdg', 'autostart')
++    autostart_dir = join_paths(sysconfdir_install, 'xdg', 'autostart')
+     meson.add_install_script('install-file.py',
+                              desktop_file.full_path(),
+                              autostart_dir)
+diff --git a/meson.build b/meson.build
+index fde6fa3..39b7b0a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -12,7 +12,11 @@ gclue_api_version='2.0'
+ datadir = join_paths(get_option('prefix'), get_option('datadir'))
+ includedir = join_paths(get_option('prefix'), get_option('includedir'))
+ libexecdir = join_paths(get_option('prefix'), get_option('libexecdir'))
+-sysconfdir = join_paths(get_option('prefix'), get_option('sysconfdir'))
++if get_option('sysconfdir_install') != ''
++  sysconfdir_install = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
++else
++  sysconfdir_install = get_option('sysconfdir')
++endif
+ localedir = join_paths(datadir, 'locale')
+ 
+ header_dir = 'libgeoclue-' + gclue_api_version
+@@ -29,7 +33,7 @@ conf.set_quoted('PACKAGE_URL', 'https://gitlab.freedesktop.org/geoclue/geoclue/w
+ conf.set_quoted('PACKAGE_BUGREPORT', 'https://gitlab.freedesktop.org/geoclue/geoclue/issues/new')
+ conf.set_quoted('TEST_SRCDIR', meson.source_root() + '/data/')
+ conf.set_quoted('LOCALEDIR', localedir)
+-conf.set_quoted('SYSCONFDIR', sysconfdir)
++conf.set_quoted('SYSCONFDIR', get_option('sysconfdir'))
+ conf.set_quoted('MOZILLA_API_KEY', get_option('mozilla-api-key'))
+ conf.set10('GCLUE_USE_3G_SOURCE', get_option('3g-source'))
+ conf.set10('GCLUE_USE_CDMA_SOURCE', get_option('cdma-source'))
+diff --git a/meson_options.txt b/meson_options.txt
+index 83bc60e..b726329 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -34,6 +34,9 @@ option('systemd-system-unit-dir',
+ option('dbus-srv-user',
+        type: 'string', value: 'root',
+        description: 'The user (existing) as which the service will run')
++option('sysconfdir_install',
++       type: 'string', value: '',
++       description: 'sysconfdir to use during installation')
+ option('mozilla-api-key',
+        type: 'string', value: 'geoclue',
+        description: 'Your API key for Mozilla Location Service')
diff --git a/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/default.nix b/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/default.nix
new file mode 100644
index 000000000000..e8b629b72e67
--- /dev/null
+++ b/pkgs/desktops/pantheon/apps/elementary-calendar/geoclue/default.nix
@@ -0,0 +1,112 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, fetchpatch
+, intltool
+, meson
+, ninja
+, pkg-config
+, gtk-doc
+, docbook-xsl-nons
+, docbook_xml_dtd_412
+, glib
+, json-glib
+, libsoup_3
+, libnotify
+, gdk-pixbuf
+, modemmanager
+, avahi
+, glib-networking
+, python3
+, wrapGAppsHook
+, gobject-introspection
+, vala
+, withDemoAgent ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "geoclue";
+  version = "2.6.0";
+
+  outputs = [ "out" "dev" "devdoc" ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = pname;
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-TbuO9wpyjtvyvqaCryaTOunR0hVVlJuqENWQQpcMcz4=";
+  };
+
+  patches = [
+    # Port to libsoup_3
+    # https://gitlab.freedesktop.org/geoclue/geoclue/-/merge_requests/129
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/geoclue/geoclue/-/commit/9c46c38096193988103bf4c2fa63d76b55e5b1d0.patch";
+      sha256 = "sha256-2VgvPcOb19dJ9tJc/TeS2/5OsUFeuYAZ/YF/4Dg7tgs=";
+    })
+
+    ./add-option-for-installation-sysconfdir.patch
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    meson
+    ninja
+    wrapGAppsHook
+    python3
+    vala
+    gobject-introspection
+    # devdoc
+    gtk-doc
+    docbook-xsl-nons
+    docbook_xml_dtd_412
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    libsoup_3
+    avahi
+  ] ++ lib.optionals withDemoAgent [
+    libnotify
+    gdk-pixbuf
+  ] ++ lib.optionals (!stdenv.isDarwin) [
+    modemmanager
+  ];
+
+  propagatedBuildInputs = [
+    glib
+    glib-networking
+  ];
+
+  mesonFlags = [
+    "-Dsystemd-system-unit-dir=${placeholder "out"}/etc/systemd/system"
+    "-Ddemo-agent=${lib.boolToString withDemoAgent}"
+    "--sysconfdir=/etc"
+    "-Dsysconfdir_install=${placeholder "out"}/etc"
+    "-Dmozilla-api-key=5c28d1f4-9511-47ff-b11a-2bef80fc177c"
+    "-Ddbus-srv-user=geoclue"
+    "-Ddbus-sys-dir=${placeholder "out"}/share/dbus-1/system.d"
+  ] ++ lib.optionals stdenv.isDarwin [
+    "-D3g-source=false"
+    "-Dcdma-source=false"
+    "-Dmodem-gps-source=false"
+    "-Dnmea-source=false"
+  ];
+
+  postPatch = ''
+    chmod +x demo/install-file.py
+    patchShebangs demo/install-file.py
+  '';
+
+  meta = with lib; {
+    broken = stdenv.isDarwin;
+    description = "Geolocation framework and some data providers";
+    homepage = "https://gitlab.freedesktop.org/geoclue/geoclue/wikis/home";
+    maintainers = with maintainers; [ raskin ];
+    platforms = with platforms; linux ++ darwin;
+    license = licenses.lgpl2;
+  };
+}

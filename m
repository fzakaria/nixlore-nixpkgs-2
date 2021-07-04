From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] instant-messengers/chatty: init at 0.3.2
Date: Sun, 04 Jul 2021 10:03:08 +0000
Message-ID: <129228.patch.ebdec09d0d99@nixpkgs.nixlore.dev>
In-Reply-To: <129228@nixpkgs.nixlore.dev>
References: <129228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129228/commits/ebdec09d0d99967f47d4c6305149cfba79eb0ea5
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/chatty/default.nix     | 103 ++++++++++++++++++
 .../chatty/disable-accounts-test.patch        |  12 ++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 117 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/chatty/default.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/chatty/disable-accounts-test.patch

diff --git a/pkgs/applications/networking/instant-messengers/chatty/default.nix b/pkgs/applications/networking/instant-messengers/chatty/default.nix
new file mode 100644
index 000000000000..c3143d1db85d
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/chatty/default.nix
@@ -0,0 +1,103 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, meson
+, ninja
+, pkg-config
+, libhandy
+, libphonenumber
+, libgcrypt
+, pidgin
+, protobuf
+, modemmanager
+, folks
+, gtk3
+, gom
+, feedbackd
+, evolution-data-server
+, glib
+, desktop-file-utils
+, appstream-glib
+, libgdata
+, olm
+, dbus
+, vala
+, wrapGAppsHook
+, xvfb-run
+, python3
+, sqlite
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chatty";
+  version = "0.3.2";
+
+  src = fetchFromGitLab {
+    domain = "source.puri.sm";
+    owner = "Librem5";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1kznkcm1pdp9m21swwzzlpb44qmgvmc233k0ngdp56f1qz522pzy";
+  };
+
+  patches = [
+    # https://source.puri.sm/Librem5/chatty/-/issues/508
+    ./disable-accounts-test.patch
+  ];
+
+  postPatch = ''
+    patchShebangs build-aux/meson/postinstall.py
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    appstream-glib
+    vala
+    wrapGAppsHook
+    python3
+  ];
+
+  buildInputs = [
+    evolution-data-server
+    gom
+    feedbackd
+    gtk3
+    libgcrypt
+    libgdata # required by some dependency transitively
+    libhandy
+    libphonenumber
+    modemmanager
+    pidgin
+    protobuf
+    olm
+    sqlite
+  ];
+
+  checkInputs = [
+    dbus
+    xvfb-run
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    NO_AT_BRIDGE=1 \
+    XDG_DATA_DIRS=${folks}/share/gsettings-schemas/${folks.name} \
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus.daemon}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+    runHook postCheck
+  '';
+
+  meta = with lib; {
+    description = "XMPP and SMS messaging via libpurple and Modemmanager";
+    homepage = "https://source.puri.sm/Librem5/chatty";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ tomfitzhenry ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/chatty/disable-accounts-test.patch b/pkgs/applications/networking/instant-messengers/chatty/disable-accounts-test.patch
new file mode 100644
index 000000000000..38c9cfcff5c5
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/chatty/disable-accounts-test.patch
@@ -0,0 +1,12 @@
+diff --git a/tests/meson.build b/tests/meson.build
+index e9a2f89..8848e7b 100644
+--- a/tests/meson.build
++++ b/tests/meson.build
+@@ -10,7 +10,6 @@ env.set('GSETTINGS_SCHEMA_DIR', join_paths(meson.build_root(), 'data'))
+ env.set('MALLOC_CHECK_', '2')
+ 
+ test_items = [
+-  'account',
+   'history',
+   'settings',
+   'utils',
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38969dc50f71..b170cb87cb8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1355,6 +1355,8 @@ in
 
   catcli = python3Packages.callPackage ../tools/filesystems/catcli { };
 
+  chatty = callPackage ../applications/networking/instant-messengers/chatty { };
+
   chezmoi = callPackage ../tools/misc/chezmoi { };
 
   chipsec = callPackage ../tools/security/chipsec {

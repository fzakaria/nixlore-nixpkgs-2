From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsForQt5.qtsystems: init at unstable-2019-01-03
Date: Thu, 02 Feb 2023 13:04:49 +0000
Message-ID: <214179.patch.4132771c4f68@nixpkgs.nixlore.dev>
In-Reply-To: <214179@nixpkgs.nixlore.dev>
References: <214179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214179/commits/4132771c4f68f80afb9f351abf6f5b261c6f0f9f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qtsystems/default.nix           | 116 ++++++++++++++++++
 pkgs/top-level/qt5-packages.nix               |   2 +
 2 files changed, 118 insertions(+)
 create mode 100644 pkgs/development/libraries/qtsystems/default.nix

diff --git a/pkgs/development/libraries/qtsystems/default.nix b/pkgs/development/libraries/qtsystems/default.nix
new file mode 100644
index 000000000000..da3e441102f7
--- /dev/null
+++ b/pkgs/development/libraries/qtsystems/default.nix
@@ -0,0 +1,116 @@
+{ mkDerivation
+, stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, bluez
+, dbus
+, libevdev
+, libX11
+, perl
+, pkg-config
+, qmake
+, qtbase
+, qtdeclarative
+, udev
+# No examples available on Darwin
+, withExamples ? (!stdenv.hostPlatform.isDarwin)
+}:
+
+mkDerivation rec {
+  pname = "qtsystems";
+  version = "unstable-2019-01-03";
+
+  src = fetchFromGitHub {
+    owner = "qt";
+    repo = "qtsystems";
+    rev = "e3332ee38d27a134cef6621fdaf36687af1b6f4a";
+    hash = "sha256-P8MJgWiDDBCYo+icbNva0LODy0W+bmQTS87ggacuMP0=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # Enable building with udisks support
+    (fetchpatch {
+      url = "https://salsa.debian.org/qt-kde-team/qt/qtsystems/-/raw/a23fd92222c33479d7f3b59e48116def6b46894c/debian/patches/2001_build_with_udisk.patch";
+      hash = "sha256-B/z/+tai01RU/bAJSCp5a0/dGI8g36nwso8MiJv27YM=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace src/tools/{servicefw,sfwlisten}/*.pro \
+      --replace '$$[QT_INSTALL_BINS]' "$dev/bin/"
+    substituteInPlace $(find examples -name '*.pro') \
+      --replace '$$[QT_INSTALL_EXAMPLES]' "$dev/share/examples"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    perl
+    pkg-config
+    qmake
+  ];
+
+  buildInputs = [
+    qtbase
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    bluez
+    libevdev
+    libX11
+    udev
+  ] ++ lib.optionals withExamples [
+    qtdeclarative
+  ];
+
+  nativeCheckInputs = [
+    dbus
+  ];
+
+  qmakeFlags = [
+    "CONFIG+=git_build"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "CONFIG+=ofono"
+    "CONFIG+=udisks"
+    "CONFIG+=upower"
+  ] ++ lib.optionals withExamples [
+    "QT_BUILD_PARTS+=examples"
+  ] ++ lib.optionals doCheck [
+    "CONFIG+=tests"
+    "QT_BUILD_PARTS+=tests"
+  ];
+
+  dontWrapQtApps = true;
+
+  # No test cases available on Darwin
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform && !stdenv.hostPlatform.isDarwin;
+
+  checkPhase = ''
+    runHook preCheck
+
+    export HOME=$PWD
+    export XDG_DATA_HOME=$PWD/.local/share
+    export LD_LIBRARY_PATH=$PWD/lib
+    dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- make check -C tests
+
+    runHook postCheck
+  '';
+
+  postFixup = lib.optionalString withExamples ''
+    for example in $(find $dev/share/examples -type f -executable); do
+      wrapQtApp $example
+    done
+  '';
+
+  meta = with lib; {
+    description = "Qt Systems";
+    homepage = "https://github.com/qt/qtsystems";
+    license = with licenses; [ lgpl3Only /* or */ gpl2Plus ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ OPNA2608 ];
+  };
+}
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index f8139b7dab52..2ae0fd5ea7c3 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -216,6 +216,8 @@ in (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGea
 
   qtstyleplugin-kvantum = callPackage ../development/libraries/qtstyleplugin-kvantum { };
 
+  qtsystems = callPackage ../development/libraries/qtsystems { };
+
   quazip = callPackage ../development/libraries/quazip { };
 
   qwt = callPackage ../development/libraries/qwt/default.nix { };

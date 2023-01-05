From: "willemml" <willem@leit.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbittorrent: add aarch64-darwin and x86_64-darwin to platforms
Date: Thu, 05 Jan 2023 18:45:10 +0000
Message-ID: <209197.patch.5580bc98f4ac@nixpkgs.nixlore.dev>
In-Reply-To: <209197@nixpkgs.nixlore.dev>
References: <209197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209197/commits/5580bc98f4ac72551f36cebf7331de4b499a8cb7
X-GitHub-Login: willemml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/qbittorrent/darwin.nix     | 29 +++++++++++
 .../networking/p2p/qbittorrent/default.nix    | 49 +++++--------------
 .../networking/p2p/qbittorrent/linux.nix      | 44 +++++++++++++++++
 3 files changed, 85 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/applications/networking/p2p/qbittorrent/darwin.nix
 create mode 100644 pkgs/applications/networking/p2p/qbittorrent/linux.nix

diff --git a/pkgs/applications/networking/p2p/qbittorrent/darwin.nix b/pkgs/applications/networking/p2p/qbittorrent/darwin.nix
new file mode 100644
index 000000000000..26d2f8ad5d01
--- /dev/null
+++ b/pkgs/applications/networking/p2p/qbittorrent/darwin.nix
@@ -0,0 +1,29 @@
+{ mkDerivation, lib, fetchurl, meta, version, pname, undmg, makeWrapper }:
+
+let appName = "qBittorrent";
+in mkDerivation {
+  inherit pname meta version;
+
+  src = fetchurl {
+    url = "https://phoenixnap.dl.sourceforge.net/project/qbittorrent/qbittorrent-mac/qbittorrent-${version}/qbittorrent-${version}.dmg";
+    sha256 = "sha256-9h+gFAEU0tKrltOjnOKLfylbbBunGZqvPzQogdP9uQM=";
+  };
+
+  nativeBuildInputs = [ undmg makeWrapper ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r "${appName}.app" $out/Applications
+
+    # wrap executable to $out/bin
+    mkdir -p $out/bin
+    makeWrapper "$out/Applications/${appName}.app/Contents/MacOS/${pname}" "$out/bin/${pname}"
+
+    runHook postInstall
+  '';
+}
+
diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
index 1b4f12874dbd..86720e485f19 100644
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ b/pkgs/applications/networking/p2p/qbittorrent/default.nix
@@ -1,53 +1,28 @@
-{ mkDerivation, lib, fetchFromGitHub, pkg-config
-, boost, libtorrent-rasterbar, qtbase, qttools, qtsvg
+{ lib, callPackage, stdenv
 , debugSupport ? false
 , guiSupport ? true, dbus ? null # GUI (disable to run headless)
 , webuiSupport ? true # WebUI
 , trackerSearch ? true, python3 ? null
 }:
 
-assert guiSupport -> (dbus != null);
-assert trackerSearch -> (python3 != null);
-
 with lib;
-mkDerivation rec {
+let
   pname = "qbittorrent";
   version = "4.4.5";
 
-  src = fetchFromGitHub {
-    owner = "qbittorrent";
-    repo = "qBittorrent";
-    rev = "release-${version}";
-    sha256 = "sha256-EgRDNOJ4szdZA5ipOuGy2R0oVdjWcuqPU3ecU3ZNK3g=";
-  };
-
-  enableParallelBuilding = true;
-
-  # NOTE: 2018-05-31: CMake is working but it is not officially supported
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ boost libtorrent-rasterbar qtbase qttools qtsvg ]
-    ++ optional guiSupport dbus # D(esktop)-Bus depends on GUI support
-    ++ optional trackerSearch python3;
-
-  # Otherwise qm_gen.pri assumes lrelease-qt5, which does not exist.
-  QMAKE_LRELEASE = "lrelease";
-
-  configureFlags = [
-    "--with-boost-libdir=${boost.out}/lib"
-    "--with-boost=${boost.dev}" ]
-    ++ optionals (!guiSupport) [ "--disable-gui" "--enable-systemd" ] # Also place qbittorrent-nox systemd service files
-    ++ optional (!webuiSupport) "--disable-webui"
-    ++ optional debugSupport "--enable-debug";
-
-  qtWrapperArgs = optional trackerSearch "--prefix PATH : ${makeBinPath [ python3 ]}";
-
-  meta = {
+  meta = with lib; {
     description = "Featureful free software BitTorrent client";
     homepage    = "https://www.qbittorrent.org/";
     changelog   = "https://github.com/qbittorrent/qBittorrent/blob/release-${version}/Changelog";
     license     = licenses.gpl2Plus;
-    platforms   = platforms.linux;
+    platforms   = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ Anton-Latukha ];
   };
-}
+
+  package = (callPackage (if stdenv.isLinux then ./linux.nix else ./darwin.nix)
+    (if stdenv.isLinux then {
+      inherit version meta pname debugSupport guiSupport dbus webuiSupport trackerSearch python3;
+    } else {
+      inherit version meta pname;
+    }));
+in package
diff --git a/pkgs/applications/networking/p2p/qbittorrent/linux.nix b/pkgs/applications/networking/p2p/qbittorrent/linux.nix
new file mode 100644
index 000000000000..1135b1732bee
--- /dev/null
+++ b/pkgs/applications/networking/p2p/qbittorrent/linux.nix
@@ -0,0 +1,44 @@
+{ mkDerivation, fetchFromGitHub, pkg-config, lib
+, boost, libtorrent-rasterbar, qtbase, qttools, qtsvg
+, debugSupport ? false
+, guiSupport ? true, dbus ? null # GUI (disable to run headless)
+, webuiSupport ? true # WebUI
+, trackerSearch ? true, python3 ? null
+, meta, version, pname
+}:
+
+assert guiSupport -> (dbus != null);
+assert trackerSearch -> (python3 != null);
+
+with lib;
+mkDerivation {
+  inherit meta version pname;
+
+  src = fetchFromGitHub {
+    owner = "qbittorrent";
+    repo = "qBittorrent";
+    rev = "release-${version}";
+    sha256 = "sha256-EgRDNOJ4szdZA5ipOuGy2R0oVdjWcuqPU3ecU3ZNK3g=";
+  };
+
+  enableParallelBuilding = true;
+
+  # NOTE: 2018-05-31: CMake is working but it is not officially supported
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ boost libtorrent-rasterbar qtbase qttools qtsvg ]
+    ++ optional guiSupport dbus # D(esktop)-Bus depends on GUI support
+    ++ optional trackerSearch python3;
+
+  # Otherwise qm_gen.pri assumes lrelease-qt5, which does not exist.
+  QMAKE_LRELEASE = "lrelease";
+
+  configureFlags = [
+    "--with-boost-libdir=${boost.out}/lib"
+    "--with-boost=${boost.dev}" ]
+    ++ optionals (!guiSupport) [ "--disable-gui" "--enable-systemd" ] # Also place qbittorrent-nox systemd service files
+    ++ optional (!webuiSupport) "--disable-webui"
+    ++ optional debugSupport "--enable-debug";
+
+  qtWrapperArgs = optional trackerSearch "--prefix PATH : ${makeBinPath [ python3 ]}";
+}

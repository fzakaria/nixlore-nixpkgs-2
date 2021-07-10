From: =?utf-8?q?Martin_=C3=98in=C3=A6s_Myrseth?= <myrseth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: init at version 41.7.0.19440
Date: Sat, 10 Jul 2021 14:17:34 +0000
Message-ID: <129851.patch.29d6b2257a6e@nixpkgs.nixlore.dev>
In-Reply-To: <129851@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851/commits/29d6b2257a6eeb43dc6b8b7c1576288825250a11
X-GitHub-Login: myme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds a derivation for the Cisco Webex collaboration app,
supporting calls, meetings, messaging and events.

Home page: https://www.webex.com/
---
 maintainers/maintainer-list.nix               |  6 ++
 .../instant-messengers/webex/default.nix      | 95 +++++++++++++++++++
 .../instant-messengers/webex/update.sh        |  8 ++
 .../instant-messengers/webex/version.json     |  5 +
 .../instant-messengers/webex/webex.svg        | 11 +++
 pkgs/top-level/all-packages.nix               |  2 +
 6 files changed, 127 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/webex/default.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/webex/update.sh
 create mode 100644 pkgs/applications/networking/instant-messengers/webex/version.json
 create mode 100644 pkgs/applications/networking/instant-messengers/webex/webex.svg

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98ac2f8dfac0..0e3bb60e3e1d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7355,6 +7355,12 @@
     githubId = 43796009;
     name = "Max Wilson";
   };
+  myme = {
+    email = "myrseth@gmail.com";
+    github = "myme";
+    githubId = 148158;
+    name = "Martin Myrseth";
+  };
   myrl = {
     email = "myrl.0xf@gmail.com";
     github = "myrl";
diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
new file mode 100644
index 000000000000..c9076b6de3a8
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/webex/default.nix
@@ -0,0 +1,95 @@
+{ lib, stdenv, fetchurl, patchelf, makeDesktopItem
+, alsa-lib, at-spi2-atk, at-spi2-core, atk, cups, dbus, expat, fontconfig
+, freetype, glib, harfbuzz, libdrm, libgcrypt, libglvnd, libkrb5, libpulseaudio
+, libsecret, udev, libxcb, libxkbcommon, lshw, mesa, nspr, nss, pango, zlib
+, libX11, libXcomposite, libXcursor, libXdamage, libXext , libXfixes, libXi
+, libXrandr, libXrender, libXtst, libxshmfence, xcbutil , xcbutilimage
+, xcbutilkeysyms, xcbutilrenderutil, xcbutilwm, p7zip, wayland
+, enableWayland ? false
+}:
+
+let
+  inherit (lib) optional;
+  name = "Webex";
+  binaryName = "CiscoCollabHost";
+  versionSpec = builtins.fromJSON (builtins.readFile ./version.json);
+
+in stdenv.mkDerivation rec {
+  pname = "webex";
+  version = versionSpec.version;
+
+  src = fetchurl {
+    url = versionSpec.packageLocation;
+    sha256 = versionSpec.checksum;
+  };
+
+  nativeBuildInputs = [ patchelf ];
+
+  buildInputs = [ alsa-lib at-spi2-atk at-spi2-core atk cups dbus expat
+                  fontconfig freetype glib harfbuzz lshw mesa nspr nss pango
+                  zlib libdrm libgcrypt libglvnd libkrb5 libpulseaudio libsecret
+                  udev libxcb libxkbcommon libX11 libXcomposite libXcursor
+                  libXdamage libXext libXfixes libXi libXrandr libXrender
+                  libXtst libxshmfence xcbutil xcbutilimage xcbutilkeysyms
+                  xcbutilrenderutil xcbutilwm p7zip]
+        ++ optional enableWayland wayland;
+
+  libPath = lib.makeLibraryPath buildInputs
+          + ":$out/opt/Webex/lib"
+          + ":$out/opt/Webex/bin";
+
+  unpackPhase = ''
+    7z x $src
+    mv Webex_ubuntu/opt .
+  '';
+
+  dontPatchELF = true;
+  dontStrip    = true;
+
+  buildPhase = ''
+    echo "Patching executables"
+    patchelf \
+      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath "${libPath}" \
+      opt/Webex/bin/CiscoCollabHost \
+      opt/Webex/bin/CiscoCollabHostCef \
+      opt/Webex/bin/CiscoCollabHostCefWM \
+      opt/Webex/bin/WebexFileSelector \
+      opt/Webex/bin/pxgsettings
+    echo "Patching libraries"
+    for each in $(find opt/Webex -type f | grep \\.so); do
+      echo "Patching $each"
+      patchelf --set-rpath "${libPath}" "$each"
+    done
+  '';
+
+  installPhase = ''
+    mkdir -p "$out"
+    cp -r opt "$out"
+    mkdir "$out/bin"
+    ln -s "$out/opt/Webex/bin/${binaryName}" "$out/bin/${pname}"
+    mkdir "$out/share"
+    ln -s "${desktopItem}/share/applications" $out/share/
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    cp ${./webex.svg} "$out/share/icons/hicolor/scalable/apps/webex.svg"
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = name;
+    exec = pname;
+    icon = pname;
+    desktopName = name;
+    genericName = meta.description;
+    categories = "Network;InstantMessaging;";
+    mimeType = "x-scheme-handler/webex";
+  };
+
+  meta = with lib; {
+    description = "Cisco Webex collaboration application";
+    homepage = "https://webex.com/";
+    downloadPage = "https://www.webex.com/downloads.html";
+    license = licenses.unfree;
+    maintainers = with lib.maintainers; [ myme uvnikita ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/networking/instant-messengers/webex/update.sh b/pkgs/applications/networking/instant-messengers/webex/update.sh
new file mode 100755
index 000000000000..ecf5e4579dbc
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/webex/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq
+
+set -euo pipefail
+
+CLIENT_UPGRADE_URL="https://client-upgrade-a.wbx2.com/client-upgrade/api/v1/webexteamsdesktop/upgrade/@me?channel=gold&model=ubuntu"
+
+curl "$CLIENT_UPGRADE_URL" | jq '.manifest | {version, packageLocation, checksum}' > version.json
diff --git a/pkgs/applications/networking/instant-messengers/webex/version.json b/pkgs/applications/networking/instant-messengers/webex/version.json
new file mode 100644
index 000000000000..5321b6f106b2
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/webex/version.json
@@ -0,0 +1,5 @@
+{
+  "version": "41.7.0.19440",
+  "packageLocation": "https://binaries.webex.com/WebexDesktop-Ubuntu-Gold/20210707172541/Webex_ubuntu.7z",
+  "checksum": "199e6d20173fece575f87a5573895b808d954fada95f7b138bcec9966b0c42b9"
+}
diff --git a/pkgs/applications/networking/instant-messengers/webex/webex.svg b/pkgs/applications/networking/instant-messengers/webex/webex.svg
new file mode 100644
index 000000000000..c0e2d85213e6
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/webex/webex.svg
@@ -0,0 +1,11 @@
+<svg width="17" height="16" viewBox="0 0 17 16" fill="none" xmlns="http://www.w3.org/2000/svg">
+    <g id="teams-icon-color">
+<path fill-rule="evenodd" clip-rule="evenodd" d="M13.7745 8.08432C13.7745 11.154 11.2865 13.6422 8.2172 13.6422C5.14789 13.6422 2.65991 11.154 2.65991 8.08432C2.65991 5.01468 5.14789 2.52643 8.2172 2.52643C11.2865 2.52643 13.7745 5.01468 13.7745 8.08432" fill="white"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M12.9314 3.34064C12.3886 2.79242 11.7726 2.36076 11.115 2.04362C12.2994 4.48775 11.8772 7.51243 9.84509 9.54055C7.81314 11.5683 4.78307 11.9897 2.33432 10.8086C2.64098 11.4414 3.05357 12.036 3.57595 12.5639L3.63271 12.6208C6.20034 15.1833 10.3636 15.1833 12.9314 12.6208C15.499 10.0581 15.499 5.90333 12.9314 3.34064" fill="#6EBE4A"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M3.66578 4.83126C3.29193 4.83126 2.91824 4.68895 2.63314 4.40432C2.06276 3.83522 2.06276 2.91244 2.63314 2.34335C4.14725 0.832275 6.16017 0.000106812 8.30141 0.000106812C9.10806 0.000106812 9.76163 0.65257 9.76163 1.45762C9.76163 2.26251 9.10806 2.91514 8.30141 2.91514C6.94038 2.91514 5.66085 3.44398 4.69843 4.40432C4.41332 4.68895 4.03964 4.83126 3.66578 4.83126" fill="#D541D8"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M8.55476 0.0234985C9.24033 0.143414 9.7617 0.73912 9.7617 1.4576C9.7617 2.20118 9.20345 2.81356 8.48251 2.90266C11.2177 2.99849 13.4137 5.24741 13.4137 8.00009C13.4137 7.20447 14.06 6.55958 14.8571 6.55958C15.6543 6.55958 16.3006 7.20447 16.3006 8.00009C16.3006 3.68312 12.8485 0.157899 8.55476 0.0234985" fill="#FBAB18"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M14.8572 6.55949C14.0601 6.55949 13.4138 7.20438 13.4138 8C13.4138 10.7527 11.2178 13.0016 8.48245 13.0974C9.20339 13.1867 9.76164 13.7991 9.76164 14.5427C9.76164 15.2611 9.24027 15.8568 8.55487 15.9768C12.8485 15.8424 16.3006 12.3171 16.3006 8C16.3006 7.20438 15.6542 6.55949 14.8572 6.55949" fill="#005073"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M4.57156 4.51593C4.30683 4.72545 3.98653 4.83105 3.66572 4.83105C3.29187 4.83105 2.91818 4.68873 2.63308 4.4041C2.1304 3.90254 2.07145 3.12646 2.45491 2.55956C1.12082 3.98642 0.302216 5.89901 0.302216 7.99989C0.302216 10.1008 1.12099 12.0135 2.45524 13.4406C2.07145 12.8737 2.13023 12.0972 2.63308 11.5955C3.16321 11.0667 3.99849 11.0301 4.57139 11.4837C3.71507 10.571 3.18914 9.34591 3.18914 7.99989C3.18914 6.6537 3.71507 5.42861 4.57156 4.51593" fill="#FF3D67"/>
+<path fill-rule="evenodd" clip-rule="evenodd" d="M8.3014 15.9998C6.16016 15.9998 4.14707 15.1677 2.63313 13.6566C2.06292 13.0873 2.06292 12.1646 2.63313 11.5955C3.20368 11.0262 4.12855 11.0265 4.69843 11.5955C5.66085 12.556 6.94037 13.0848 8.3014 13.0848C9.10805 13.0848 9.76162 13.7374 9.76162 14.5425C9.76162 15.3472 9.10805 15.9998 8.3014 15.9998" fill="#00BCEB"/>
+</g>
+</svg>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d6b95e8f4a3..13551ac5c449 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27767,6 +27767,8 @@ in
 
   webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };
 
+  webex = callPackage ../applications/networking/instant-messengers/webex {};
+
   webmacs = libsForQt5.callPackage ../applications/networking/browsers/webmacs {};
 
   webssh = with python3Packages; toPythonApplication webssh;

From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera-dev: init at 101.0.4843.0
Date: Wed, 17 May 2023 23:57:17 +0000
Message-ID: <232524.patch.f445965331f8@nixpkgs.nixlore.dev>
In-Reply-To: <232524@nixpkgs.nixlore.dev>
References: <232524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232524/commits/f445965331f87a2912ee776eb31edd814edc14ad
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

opera-beta: init at 101.0.4843.5

opera: 100.0.4815.21 -> 100.0.4815.30

Added an update.py and split the default.nix into a browser.nix
so that all 3 versions can be built the same way chromium and
microsoft-edge are handled.
---
 .../networking/browsers/opera/browser.nix     | 154 +++++++++++++++++
 .../networking/browsers/opera/default.nix     | 156 ++----------------
 .../networking/browsers/opera/update.py       |  87 ++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 4 files changed, 261 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/opera/browser.nix
 create mode 100755 pkgs/applications/networking/browsers/opera/update.py

diff --git a/pkgs/applications/networking/browsers/opera/browser.nix b/pkgs/applications/networking/browsers/opera/browser.nix
new file mode 100644
index 000000000000..9edd8191615c
--- /dev/null
+++ b/pkgs/applications/networking/browsers/opera/browser.nix
@@ -0,0 +1,154 @@
+{ channel, channelRoot, version, sha256 }:
+
+{ alsa-lib
+, atk
+, cairo
+, cups
+, curl
+, dbus
+, dpkg
+, expat
+, fetchurl
+, fontconfig
+, freetype
+, gdk-pixbuf
+, glib
+, gtk3
+, gtk4
+, icu
+, lib
+, libX11
+, libxcb
+, libXScrnSaver
+, libXcomposite
+, libXcursor
+, libXdamage
+, libXext
+, libXfixes
+, libXi
+, libXrandr
+, libXrender
+, libXtst
+, libdrm
+, libnotify
+, libpulseaudio
+, libuuid
+, libxshmfence
+, mesa
+, nspr
+, nss
+, pango
+, stdenv
+, systemd
+, at-spi2-atk
+, at-spi2-core
+, autoPatchelfHook
+, wrapGAppsHook
+, qt5
+, proprietaryCodecs ? false
+, vivaldi-ffmpeg-codecs
+}:
+
+let
+  baseName = "opera";
+
+  longName = if channel == "stable"
+             then baseName
+             else baseName + "-" + channel;
+
+  mirror = "https://get.geo.opera.com/pub/";
+in
+stdenv.mkDerivation rec {
+  pname = longName;
+  inherit version;
+
+  src = fetchurl {
+    url = "${mirror}/${channelRoot}/${version}/linux/${baseName}-${channel}_${version}_amd64.deb";
+    inherit sha256;
+  };
+
+  unpackPhase = "dpkg-deb -x $src .";
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    wrapGAppsHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    curl
+    dbus
+    expat
+    fontconfig.lib
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libX11
+    libXScrnSaver
+    libXcomposite
+    libXcursor
+    libXdamage
+    libXext
+    libXfixes
+    libXi
+    libXrandr
+    libXrender
+    libXtst
+    libdrm
+    libnotify
+    libuuid
+    libxcb
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+  ];
+
+  runtimeDependencies = [
+    # Works fine without this except there is no sound.
+    libpulseaudio.out
+
+    # This is a little tricky. Without it the app starts then crashes. Then it
+    # brings up the crash report, which also crashes. `strace -f` hints at a
+    # missing libudev.so.0.
+    (lib.getLib systemd)
+
+    # Fix startup crash/corruption error on v100 +
+    icu
+
+    # Error at startup:
+    # "Illegal instruction (core dumped)"
+    gtk3
+    gtk4
+  ] ++ lib.optionals proprietaryCodecs [
+    vivaldi-ffmpeg-codecs
+  ];
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r usr $out
+    cp -r usr/share $out/share
+    ln -s $out/usr/bin/${longName} $out/bin/
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.opera.com";
+    description = "Faster, safer and smarter web browser";
+    platforms = [ "x86_64-linux" ];
+    license = licenses.unfree;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ kindrowboat m1cr0man ];
+  };
+}
diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index b7fa22792d94..aeb057b16abd 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -1,142 +1,20 @@
-{ alsa-lib
-, atk
-, cairo
-, cups
-, curl
-, dbus
-, dpkg
-, expat
-, fetchurl
-, fontconfig
-, freetype
-, gdk-pixbuf
-, glib
-, gtk3
-, gtk4
-, lib
-, libX11
-, libxcb
-, libXScrnSaver
-, libXcomposite
-, libXcursor
-, libXdamage
-, libXext
-, libXfixes
-, libXi
-, libXrandr
-, libXrender
-, libXtst
-, libdrm
-, libnotify
-, libpulseaudio
-, libuuid
-, libxshmfence
-, mesa
-, nspr
-, nss
-, pango
-, stdenv
-, systemd
-, at-spi2-atk
-, at-spi2-core
-, autoPatchelfHook
-, wrapGAppsHook
-, qt5
-, proprietaryCodecs ? false
-, vivaldi-ffmpeg-codecs
-}:
-
-let
-  mirror = "https://get.geo.opera.com/pub/opera/desktop";
-in
-stdenv.mkDerivation rec {
-  pname = "opera";
-  version = "100.0.4815.21";
-
-  src = fetchurl {
-    url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-bDCj4ZtULO1JkuAsqy2ppcWOshgGRG03qlb3KV3CtSE=";
+{
+  stable = import ./browser.nix {
+    channel = "stable";
+    channelRoot = "opera/desktop";
+    version = "100.0.4815.30";
+    sha256 = "sha256-7JWN6SAqkrQeYAFU9IAgyr4kjS7FkTpX+qnn6wnfc7Q=";
   };
-
-  unpackPhase = "dpkg-deb -x $src .";
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    wrapGAppsHook
-    qt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig.lib
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libX11
-    libXScrnSaver
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXrandr
-    libXrender
-    libXtst
-    libdrm
-    libnotify
-    libuuid
-    libxcb
-    libxshmfence
-    mesa
-    nspr
-    nss
-    pango
-    stdenv.cc.cc.lib
-  ];
-
-  runtimeDependencies = [
-    # Works fine without this except there is no sound.
-    libpulseaudio.out
-
-    # This is a little tricky. Without it the app starts then crashes. Then it
-    # brings up the crash report, which also crashes. `strace -f` hints at a
-    # missing libudev.so.0.
-    (lib.getLib systemd)
-
-    # Error at startup:
-    # "Illegal instruction (core dumped)"
-    gtk3
-    gtk4
-  ] ++ lib.optionals proprietaryCodecs [
-    vivaldi-ffmpeg-codecs
-  ];
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r usr $out
-    cp -r usr/share $out/share
-    ln -s $out/usr/bin/opera $out/bin/opera
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.opera.com";
-    description = "Faster, safer and smarter web browser";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ kindrowboat ];
+  beta = import ./browser.nix {
+    channel = "beta";
+    channelRoot = "opera-beta";
+    version = "101.0.4843.5";
+    sha256 = "sha256-/ZzhfPtMB+cAPiQ8PnIJDlJU8kkAZ2Qi2LXHQj1arog=";
+  };
+  developer = import ./browser.nix {
+    channel = "developer";
+    channelRoot = "opera-developer";
+    version = "101.0.4843.0";
+    sha256 = "sha256-F31ybVEOQ6tJtsnZfQ9zi+Lphdw67s7SF1MRjwPBWdI=";
   };
 }
diff --git a/pkgs/applications/networking/browsers/opera/update.py b/pkgs/applications/networking/browsers/opera/update.py
new file mode 100755
index 000000000000..9c4bf4bc6a5f
--- /dev/null
+++ b/pkgs/applications/networking/browsers/opera/update.py
@@ -0,0 +1,87 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3Packages.packaging
+import base64
+from pathlib import Path
+import sys
+from urllib import request
+from http.client import HTTPResponse
+from re import compile
+import textwrap
+
+from packaging.version import Version, InvalidVersion
+
+# Name -> channel root
+CHANNELS: dict[str, str] = {
+    "stable": "opera/desktop",
+    "beta": "opera-beta",
+    "developer": "opera-developer",
+}
+
+MIRROR_URL = "https://get.geo.opera.com/pub"
+
+# versions expected to be > 5 characters
+VERSION_EXTRACTOR = compile(r'.*href="([\d\.]{5,})/"')
+
+
+def get_latest_version(channel_root: str) -> Version:
+    # Mirror returns an autoindex of the directory tree.
+    # Parses the version numbers from the names of the subdirectories.
+    url = f"{MIRROR_URL}/{channel_root}/"
+    handle: HTTPResponse
+    version = Version("0.0.0")
+    with request.urlopen(url=url) as handle:
+        for line in handle.readlines():
+            raw_version = VERSION_EXTRACTOR.match(line.decode())
+            if raw_version:
+                try:
+                    new_version = Version(raw_version.group(1))
+                except InvalidVersion:
+                    continue
+                if new_version > version:
+                    version = new_version
+    return version
+
+
+def get_version_sha256(channel: str, channel_root: str, version: str) -> str:
+    pkg = f"opera-{channel}_{version}_amd64.deb"
+    url = f"{MIRROR_URL}/{channel_root}/{version}/linux/{pkg}.sha256sum"
+    handle: HTTPResponse
+    with request.urlopen(url=url) as handle:
+        sha256sum = handle.read().decode().strip()
+        return "sha256-" + base64.b64encode(bytes.fromhex(sha256sum)).decode("ascii")
+
+
+def generate_nix(
+    channel: str,
+    channel_root: str,
+    version: Version,
+    sha256sum: str,
+) -> str:
+    return textwrap.dedent(
+        f"""\
+        {channel} = import ./browser.nix {{
+          channel = "{channel}";
+          channelRoot = "{channel_root}";
+          version = "{version}";
+          sha256 = "{sha256sum}";
+        }};"""
+    )
+
+
+def main() -> int:
+    output: list[str] = ["{"]
+    for channel, channel_root in CHANNELS.items():
+        version = get_latest_version(channel_root)
+        sha256sum = get_version_sha256(channel, channel_root, str(version))
+        print(channel, version, sha256sum)
+        output.append(
+            textwrap.indent(
+                generate_nix(channel, channel_root, version, sha256sum), "  "
+            ),
+        )
+    Path("default.nix").write_text("\n".join(output) + "\n}\n", newline="\n")
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main())
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7483108c1d4f..2bcbfe13880b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33716,7 +33716,9 @@ with pkgs;
 
   openvi = darwin.apple_sdk_11_0.callPackage ../applications/editors/openvi { };
 
-  opera = callPackage ../applications/networking/browsers/opera { };
+  opera = callPackage (import ../applications/networking/browsers/opera).stable { };
+  opera-beta = callPackage (import ../applications/networking/browsers/opera).beta { };
+  opera-dev = callPackage (import ../applications/networking/browsers/opera).developer { };
 
   oranda = callPackage ../applications/misc/oranda { };
 

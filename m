From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webex: init at 41.5.0.18815
Date: Thu, 13 May 2021 05:38:51 +0000
Message-ID: <122796.patch.166b6592f372@nixpkgs.nixlore.dev>
In-Reply-To: <122796@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796/commits/166b6592f3729e9642bc4c2a27561a1c89e86218
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/webex/default.nix      | 114 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/webex/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
new file mode 100644
index 000000000000..2c90463488eb
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/webex/default.nix
@@ -0,0 +1,114 @@
+{ stdenv
+, lib
+, fetchurl
+, dpkg
+, makeWrapper
+, autoPatchelfHook
+, libGL
+, libX11
+, libXdamage
+, libXfixes
+, libXcomposite
+, libXrandr
+, cups
+, libxkbcommon
+, libsecret
+, libxcb
+, xcbutilwm
+, xcbutilrenderutil
+, xcbutilimage
+, xcbutilkeysyms
+, libdrm
+, libxshmfence
+, fontconfig
+, mesa
+, nss
+, wayland
+, udev
+, dbus
+, glib
+, libpulseaudio
+, alsaLib
+, at-spi2-core
+, at-spi2-atk
+, harfbuzz
+}:
+stdenv.mkDerivation {
+  pname = "webex";
+  version = "41.5.0.18815";
+
+  src = fetchurl {
+    # Official link: https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb
+    # New versions get uploaded to same link, so lock url for this version in archive.org
+    url = "https://web.archive.org/web/20210529010325/https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb";
+    sha256 = "sha256-U/m2pO+H1GqXyJ6k0Df0h1iynD13y3PPy/HPlHAXx2k=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    mesa.dev # for libgbm
+    libGL
+    libX11
+    libXdamage
+    libXfixes
+    libXcomposite
+    libXrandr
+    cups
+    libxkbcommon
+    libsecret
+    libxcb
+    xcbutilwm
+    xcbutilrenderutil
+    xcbutilimage
+    xcbutilkeysyms
+    libdrm
+    libxshmfence
+    fontconfig
+    nss
+    wayland
+    udev
+    dbus
+    glib
+    libpulseaudio
+    alsaLib
+    at-spi2-core
+    at-spi2-atk
+    harfbuzz
+  ];
+
+  dontBuild = true;
+
+  unpackPhase = ''
+    dpkg-deb -R $src .
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/applications
+    cp -r opt $out/
+
+    wrapProgram $out/opt/Webex/bin/CiscoCollabHost \
+      --prefix LD_LIBRARY_PATH : $out/opt/Webex/lib
+    ln -s $out/opt/Webex/bin/CiscoCollabHost $out/bin/webex
+
+    substitute $out/opt/Webex/bin/webex.desktop $out/share/applications/webex.desktop \
+      --replace /opt/Webex/bin/ $out/opt/Webex/bin/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    license = licenses.unfree;
+    homepage = "https://www.webex.com";
+    downloadPage = "https://www.webex.com/downloads.html";
+    maintainers = with maintainers; [ pacman99 ];
+    description = "Webex for Linux";
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84b5f41d31d2..143741b033d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26971,6 +26971,8 @@ in
 
   webcamoid = libsForQt5.callPackage ../applications/video/webcamoid { };
 
+  webex = callPackage ../applications/networking/instant-messengers/webex { };
+
   webmacs = libsForQt5.callPackage ../applications/networking/browsers/webmacs {};
 
   webtorrent_desktop = callPackage ../applications/video/webtorrent_desktop {};

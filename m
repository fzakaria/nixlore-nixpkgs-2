From: =?utf-8?q?Aur=C3=A8le_Oul=C3=A8s?= <aurele@oules.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polar: init at 1.3.0
Date: Wed, 17 Nov 2021 19:09:39 +0000
Message-ID: <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
In-Reply-To: <146421@nixpkgs.nixlore.dev>
References: <146421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146421/commits/7bdc7dcdfcb08efa7e1344eab583cb165a23f2ba
X-GitHub-Login: aureleoules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../blockchains/polar/default.nix             | 84 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/applications/blockchains/polar/default.nix

diff --git a/pkgs/applications/blockchains/polar/default.nix b/pkgs/applications/blockchains/polar/default.nix
new file mode 100644
index 000000000000..b26e43905bd2
--- /dev/null
+++ b/pkgs/applications/blockchains/polar/default.nix
@@ -0,0 +1,84 @@
+{ fetchurl, lib, stdenv, autoPatchelfHook, dpkg, curl, libX11, libXext, squashfsTools
+, xorg, makeWrapper, wrapGAppsHook, freetype, glib, pango
+, atk, gdk-pixbuf, gtk3, cups, nss, libpng, libnotify, libgcrypt
+, systemd, fontconfig, ffmpeg, dbus, at-spi2-atk
+, at-spi2-core, mesa, libxkbcommon, makeDesktopItem }:
+
+let
+  desktopItem = makeDesktopItem {
+    name = "polar";
+    desktopName = "Polar";
+    comment = "One-click Bitcoin Lightning networks for local app development & testing";
+    genericName = "Polar";
+    exec = "polar --no-sandbox";
+    icon = "polar";
+    startupNotify = "true";
+    categories = "Utility;Development;";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "polar";
+  version = "1.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/jamaljsr/polar/releases/download/v${version}/${pname}-linux-amd64-v${version}.deb";
+    hash = "sha256:0wq40qf33wmyfbf5xrlqjpamfgc71nrfdkq7yn4ai0vk0vpbjcj3";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook dpkg ];
+
+  buildInputs = [
+    curl
+  ] ++ runtimeDependencies;
+
+  runtimeDependencies = map lib.getLib [
+    atk
+    dbus
+    cups
+    ffmpeg
+    fontconfig
+    freetype
+    glib
+    gtk3
+    libgcrypt
+    libnotify
+    libpng
+    libxkbcommon
+    mesa
+    nss
+    pango
+    stdenv.cc.cc
+    systemd
+    xorg.libICE
+    xorg.libSM
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    xorg.libxshmfence
+    xorg.libXtst
+  ];
+
+  unpackCmd = "dpkg -x $curSrc source";
+
+  installPhase = ''
+    mv usr $out
+    mv opt $out
+    substituteInPlace $out/share/applications/${pname}.desktop --replace /usr/ $out/
+  '';
+
+  meta = with lib; {
+    description = "One-click Bitcoin Lightning networks for local app development & testing";
+    homepage = "https://lightningpolar.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jamaljsr ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c6b850e8f57..c2b6cec28057 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29744,6 +29744,8 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
+  polar-gui = callPackage ../applications/blockchains/polar { };
+
   ethabi = callPackage ../applications/blockchains/ethabi { };
 
   pycoin = with python3Packages; toPythonApplication pycoin;

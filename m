From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inboxer: use AppImage
Date: Wed, 18 Nov 2020 16:25:00 +0000
Message-ID: <104183.patch.1c5ff0a08eb3@nixpkgs.nixlore.dev>
In-Reply-To: <104183@nixpkgs.nixlore.dev>
References: <104183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104183/commits/1c5ff0a08eb35c21762421753bc55fa229f8b12c
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

go via AppImage to ensure this will work forever onwards as this is
the last ever release
---
 .../mailreaders/inboxer/default.nix           | 98 +++++--------------
 1 file changed, 24 insertions(+), 74 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/inboxer/default.nix b/pkgs/applications/networking/mailreaders/inboxer/default.nix
index 9ba766b9d776..57503714abbb 100644
--- a/pkgs/applications/networking/mailreaders/inboxer/default.nix
+++ b/pkgs/applications/networking/mailreaders/inboxer/default.nix
@@ -1,88 +1,38 @@
-{ stdenv, fetchurl, binutils, patchelf, makeWrapper
-, expat, xorg, gdk-pixbuf, glib, gnome2, gnome3, cairo, atk, freetype, pango
-, fontconfig, dbus, nss, nspr, gtk2-x11, alsaLib, cups, libpulseaudio, udev }:
+{ stdenv, fetchurl, appimageTools }:
 
-stdenv.mkDerivation rec {
+let
   pname = "inboxer";
   version = "1.3.2";
-
-  meta = with stdenv.lib; {
-    description = "Unofficial, free and open-source Google Inbox Desktop App";
-    homepage    = "https://denysdovhan.com/inboxer";
-    maintainers = [ maintainers.mgttlinger ];
-    license     = licenses.mit;
-    platforms   = [ "x86_64-linux" ];
-  };
+  name = "${pname}-${version}";
 
   src = fetchurl {
-    url = "https://github.com/denysdovhan/inboxer/releases/download/v${version}/inboxer_${version}_amd64.deb";
-    sha256 = "0nyxas07d6ckgjazxapmc6iyakd2cddla6wflr5rhfp78d7kax3a";
+    url = "https://github.com/denysdovhan/inboxer/releases/download/v${version}/inboxer-${version}-x86_64.AppImage";
+    sha256 = "110c4g4c18j9hlp31acr9nardr2isrq3lbi2a10l2kf1ngxh7cc6";
   };
 
-  unpackPhase = ''
-    ar p $src data.tar.xz | tar xJ
-  '';
-  nativeBuildInputs = [ patchelf makeWrapper ];
-  buildInputs = [ binutils ];
-
-  preFixup = with stdenv.lib; let
-    lpath = makeLibraryPath [
-      alsaLib
-      atk
-      cairo
-      cups
-      dbus
-      nss
-      nspr
-      freetype
-      fontconfig
-      gtk2-x11
-      xorg.libX11
-      xorg.libXcursor
-      xorg.libXdamage
-      xorg.libXi
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXcomposite
-      xorg.libXtst
-      xorg.libXScrnSaver
-      xorg.libxcb
-      gdk-pixbuf
-      glib
-      pango
-      gnome2.GConf
-      gnome3.gtk
-      expat
-      stdenv.cc.cc.lib
-      libpulseaudio
-      udev
-    ];
-  in ''
-    patchelf \
-      --set-rpath "$out/opt/Inboxer:${lpath}" \
-      $out/opt/Inboxer/libnode.so
-    patchelf \
-      --set-rpath "$out/opt/Inboxer:${lpath}" \
-      $out/opt/Inboxer/libffmpeg.so
-
-    patchelf \
-      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath "$out/opt/Inboxer:${lpath}" \
-      $out/opt/Inboxer/inboxer
+  appimageContents = appimageTools.extractType2 {
+    inherit name src;
+  };
 
-    wrapProgram $out/opt/Inboxer/inboxer --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${lpath}"
-  '';
+in appimageTools.wrapType2 {
+  inherit name src;
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -R usr/share opt $out/
+  extraInstallCommands = ''
     # fix the path in the desktop file
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/inboxer.desktop $out/share/applications/inboxer.desktop
+    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/512x512/apps/inboxer.png \
+      $out/share/icons/hicolor/512x512/apps/inboxer.png
     substituteInPlace \
       $out/share/applications/inboxer.desktop \
-      --replace /opt/ $out/opt/
-    # symlink the binary to bin/
-    ln -s $out/opt/Inboxer/inboxer $out/bin/inboxer
+      --replace 'Exec=AppRun' 'Exec=${pname}'
   '';
+
+   meta = with stdenv.lib; {
+    description = "Unofficial, free and open-source Google Inbox Desktop App";
+    homepage    = "https://denysdovhan.com/inboxer";
+    maintainers = [ maintainers.mgttlinger ];
+    license     = licenses.mit;
+    platforms   = [ "x86_64-linux" ];
+  };
 }

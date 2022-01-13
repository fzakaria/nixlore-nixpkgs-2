From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace insync-portable 1.x with insync-headless 3.x
Date: Thu, 13 Jan 2022 05:36:59 +0000
Message-ID: <104515.c1011812355@nixpkgs.nixlore.dev>
In-Reply-To: <104515@nixpkgs.nixlore.dev>
References: <104515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104515#issuecomment-1011812355
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I have currently but I'm seeing the same issue as @VanCoding it seems - it isn't starting for me.

I haven't actually used it for a while but I'll have a look later and submit a PR for it once I have it working again. This should really be merged anyway (once working of course!)

```
{ alsaLib, autoPatchelfHook, dpkg, fetchurl, libGL, libthai, makeDesktopItem, makeWrapper, nss, qt5, stdenv, wayland, xorg, libxcb, zlib, ... }:

stdenv.mkDerivation rec {
  name = "insync-v3";
  version = "3.6.1.50206";

  src = fetchurl {
    url = "https://s.insynchq.com/builds/insync_${version}-focal_amd64.deb";
    sha256 = "sha256-OHZoZlLsLFkN5juvQP4TF3laDYQ7g4NULragJaZRniY=";
  };

  dontStrip = true;

  unpackPhase = ''
    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
  '';

  buildInputs = [
    alsaLib
    libGL
    libthai
    nss
    qt5.qtvirtualkeyboard
    qt5.qtwebchannel
    qt5.qtwebsockets
    qt5.qtlocation
    qt5.qtwebengine
    wayland
    xorg.libxcb
    zlib
  ];

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    makeWrapper
    qt5.wrapQtAppsHook
  ];

  postPatch = ''
    rm -f usr/lib/insync/{libGLX.so.0,libQt5*}

    substituteInPlace usr/bin/insync --replace \
      "/usr/lib/insync" "$out/lib"
  '';

  installPhase = ''
    mkdir -p $out/bin $out/lib $out/share

    cp -R usr/bin/insync $out/bin/
    cp -R usr/lib/insync/* $out/lib/
    cp -R usr/share/* $out/share/

    cp ${desktopItem}/share/applications/* $out/share/applications/

    wrapQtApp "$out/lib/insync"
  '';

  desktopItem = makeDesktopItem {
    name = "insync";
    exec = "insync start";
    icon = "insync.svg";
    type = "Application";
    desktopName = "InSync";
    categories = "Network;";
  };
}
```

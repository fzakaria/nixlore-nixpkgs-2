From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nekoray
Date: Fri, 22 Dec 2023 07:17:19 +0000
Message-ID: <244451.c1867327404@nixpkgs.nixlore.dev>
In-Reply-To: <244451@nixpkgs.nixlore.dev>
References: <244451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244451#issuecomment-1867327404
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't manage to build it from source, however patching binary seems to work as temporary solution
```Nix
{
  stdenv,
  fetchzip,
  makeDesktopItem,
  autoPatchelfHook,
  copyDesktopItems,
  qtbase,
  qtsvg,
  qttools,
  qtx11extras,
  wrapQtAppsHook,
}:
stdenv.mkDerivation rec {
  pname = "nekoray";
  version = "3.26";
  date = "2023-12-09";

  src = fetchzip {
    url = "https://github.com/MatsuriDayo/nekoray/releases/download/${version}/nekoray-${version}-${date}-linux64.zip";
    hash = "sha256-Wp97qT3VBlSxK2qAVLxm041NR0c5vi8SSI/4VdwvQTY=";
  };

  desktopItems = [
    (makeDesktopItem {
      name = pname;
      desktopName = pname;
      exec = "nekoray";
      icon = "nekoray";
      comment = "Qt based cross-platform GUI proxy configuration manager";
      categories = ["Network" "Utility"];
    })
  ];

  dontWrapQtApps = true;

  nativeBuildInputs = [autoPatchelfHook copyDesktopItems wrapQtAppsHook];
  buildInputs = [
    qtbase
    qtsvg
    qttools
    qtx11extras
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{share/icons/hicolor/128x128/apps,usr/lib/nekoray,bin}
    install -Dm755 ./{nekobox_core,nekoray_core,nekoray} $out/usr/lib/nekoray/
    install -Dm644 ./{geosite.db,geosite.dat,geoip.db,geoip.dat} $out/usr/lib/nekoray/
    install -Dm644 ./nekoray.png $out/share/icons/hicolor/128x128/apps/

    wrapQtApp $out/usr/lib/nekoray/nekoray \
      --add-flags "-- -appdata"

    mv $out/usr/lib/nekoray/nekoray $out/bin/nekoray

    runHook postInstall
  '';
}
```
It can be used as overlay, for example `nekoray = prev.libsForQt5.callPackage ./nekoray.nix {};`

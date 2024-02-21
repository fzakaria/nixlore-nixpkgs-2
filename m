From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-desktop: init at 2.0.22
Date: Wed, 21 Feb 2024 16:43:13 +0000
Message-ID: <243693.c1957252695@nixpkgs.nixlore.dev>
In-Reply-To: <243693@nixpkgs.nixlore.dev>
References: <243693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243693#issuecomment-1957252695
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimal working `x86-64-linux` package for anyone who really needs file-desktop. The main addition to this PR is adding the `libappindicator-gtk3` library. Without it, the tray doesn't work and filen is unusable.

``` nix
{ lib
, fetchurl
, makeWrapper
, appimageTools
, libappindicator-gtk3
}:
let
  pname = "filen-desktop";
  version = "2.0.24";

  src = fetchurl {
    # Package will need a hash update whenever upstream updates
    # https://github.com/FilenCloudDienste/filen-desktop/issues/208
    url = "https://cdn.filen.io/desktop/release/filen_x86_64.AppImage";
    hash = "sha256-5vkndT9V/81fUdzS+KTfAjPAGO0IJRx8QhNxBNG8nnU=";
  };

  appimageContents = appimageTools.extractType2 { inherit pname version src; };

  # Needed for the tray to function
  libPath = lib.makeLibraryPath [ libappindicator-gtk3 ];
in
appimageTools.wrapType2 rec {
  inherit pname version src;

  extraInstallCommands = ''
    mv $out/bin/${pname}-${version} $out/bin/${pname}

    source "${makeWrapper}/nix-support/setup-hook"
    wrapProgram $out/bin/${pname} \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
      --prefix LD_LIBRARY_PATH : ${libPath}

    install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=filen-desktop'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';

  meta = with lib; {
    description = "Desktop client for Filen.io";
    homepage = "https://filen.io/";
    license = licenses.agpl3Plus;
    changelog = "https://github.com/FilenCloudDienste/filen-desktop/releases/tag/v${version}";
    platforms = [ "x86_64-linux" ];
  };
}
```

I'm not going to PR this because the URL format filen uses makes it impossible to statically reference the latest version https://github.com/FilenCloudDienste/filen-desktop/issues/208. This means the package will break whenever filen updates and, I assume, makes it unsuitable for nixpkgs. Personally, I'm not interested in always using the version prior to the latest.

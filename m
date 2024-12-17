From: "npnpatidar" <npnpatidar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add Filen Desktop
Date: Tue, 17 Dec 2024 03:17:54 +0000
Message-ID: <213628.c2547419769@nixpkgs.nixlore.dev>
In-Reply-To: <213628@nixpkgs.nixlore.dev>
References: <213628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213628#issuecomment-2547419769
X-GitHub-Login: npnpatidar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ lib
, fetchurl
, makeWrapper
, appimageTools
, libappindicator-gtk3
}:
let
  pname = "filen-desktop";
  version = "latest";

  src = pkgs.fetchurl {
    url =
      "https://cdn.filen.io/@filen/desktop/release/latest/Filen_linux_x86_64.AppImage";
    sha256 = "sha256-Nao5By8Z8lMbRcp2Mgw+xaiiFzUxCm6S3SAE5FfDZpk=";
  };

  appimageContents = appimageTools.extractType2 { inherit pname version src; };
 name = "filendesktop";
  # Needed for the tray to function
  libPath = lib.makeLibraryPath [ libappindicator-gtk3 ];
in
appimageTools.wrapType2 rec {
  inherit pname version src name;

  extraInstallCommands = ''
     source "${pkgs.makeWrapper}/nix-support/setup-hook"
    wrapProgram $out/bin/${pname} \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}}" \
      --prefix LD_LIBRARY_PATH : ${libPath}

    install -m 444 -D ${appimageContents}/@${name}.desktop $out/share/applications/${pname}.desktop
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=filen-desktop'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';

  meta = with lib; {
    description = "Desktop client for Filen.io";
    homepage = "https://filen.io/";
    license = licenses.agpl3Plus;
    platforms = [ "x86_64-linux" ];
  };
}
```

this would work. If anyone can create PR for this. in my local machine it is working fine

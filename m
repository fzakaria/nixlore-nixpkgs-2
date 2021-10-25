From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MTG Arena Tool
Date: Mon, 25 Oct 2021 16:44:25 +0000
Message-ID: <142257.c951109863@nixpkgs.nixlore.dev>
In-Reply-To: <142257@nixpkgs.nixlore.dev>
References: <142257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142257#issuecomment-951109863
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone wants to tackle this one, this is what I've done so far:

```
{ lib, fetchurl, appimageTools }:

let
  pname = "mtgatool-desktop";
  version = "6.0.13";
  name = "mtgatool-desktop-${version}";
  src = fetchurl {
    url = "https://github.com/mtgatool/mtgatool-desktop/releases/download/v${version}/${pname}-${version}.AppImage";
    name = "mtgatool-desktop-${version}.AppImage";
    sha256 = "sha256-LXP3wNxtdVsn4pzEd7ikzSN0nwLyl4xXPTPk2/fzqqg=";
  };

  appimageContents = appimageTools.extractType2 {
    inherit name src;
  };

in appimageTools.wrapType2 {
  inherit name src;

  extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;

  extraInstallCommands = ''
    mv $out/bin/${name} $out/bin/${pname}
    install -m 444 -D ${appimageContents}/mtgatool-desktop.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/mtgatool-desktop.desktop \
      --replace 'Exec=AppRun' 'Exec=${pname}'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';


  meta = with lib; {
    description = "Collection browser, a deck tracker and a statistics manager for MTG Arena";
    homepage = "mtgatool.com";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ wolfangaukang ];
    platforms = [ "x86_64-linux" ];
  };
}
```

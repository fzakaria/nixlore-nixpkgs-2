From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add ubports-installer
Date: Fri, 27 Jan 2023 08:26:29 +0000
Message-ID: <212081.c1406171319@nixpkgs.nixlore.dev>
In-Reply-To: <212081@nixpkgs.nixlore.dev>
References: <212081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212081#issuecomment-1406171319
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a local package that needs cleaning up for submission:

```nix
{ lib, appimageTools, fetchurl, makeDesktopItem }:

let
  pname = "ubports-installer";

  icon = ./ubports-mascot.jpg;

  desktopItems = [
    (makeDesktopItem {
      name = pname;
      inherit icon;
      desktopName = "Ubuntu Touch Installer";
      genericName = "GUI for installing Ubuntu Touch";
      exec = "@out@/bin/ubports-installer";
      comment = "GUI for installing Ubuntu Touch";
      categories = [ "System" ];
      startupNotify = false;
      keywords = [ "system" "os" "network" "ubuntu" "touch" "mobile" ];
    })
  ];

in
appimageTools.wrapType2 rec {
  inherit pname;
  version = "0.9.8-beta";

  src = fetchurl {
    url = "https://github.com/ubports/ubports-installer/releases/download/${version}/ubports-installer_${version}_linux_x86_64.AppImage";
    hash = "sha256-oUQ4AaRiUMeklyI4xzH+krXyedqpLiA9obo5uO8JJak=";
  };

  extraInstallCommands = ''
    mv $out/bin/${pname}-${version} $out/bin/${pname}
  '' + lib.concatMapStringsSep "\n "
    (e: ''
      install -Dm444 -t $out/share/applications ${e}/share/applications/*.desktop
    '')
    desktopItems
  + ''
    install -Dm444 ${icon} $out/share/icons/apps/${pname}.jpg;

    for f in $out/share/applications/*.desktop; do
      substituteInPlace $f --subst-var out
    done
  '';

  meta = with lib; {
    description = "Ubuntu Touch installer";
    license = licenses.free;
  };
}
```

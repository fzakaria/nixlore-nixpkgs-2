From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SchildiChat
Date: Thu, 18 Feb 2021 17:42:27 +0000
Message-ID: <110856.c781519211@nixpkgs.nixlore.dev>
In-Reply-To: <110856@nixpkgs.nixlore.dev>
References: <110856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110856#issuecomment-781519211
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can also use the appimage (no search in encrypted chats though)

``` nix
{ appimageTools, lib, fetchurl }:
let
  pname = "schildichat-desktop";
  version = "1.7.20-sc1";
  name = "${pname}-${version}";

  src = fetchurl {
    url = "https://github.com/SchildiChat/schildichat-desktop/releases/download/v${version}/SchildiChat-${version}.AppImage";
    name = "${name}.AppImage";
    sha256 = "sha256-sBV6hIV1iL4j7Z4BCSbnDdhABbcFoo8wUPpHZhr3qxU=";
  };

  appimageContents = appimageTools.extract {
    name = "${pname}-${version}";
    inherit src;
  };
in appimageTools.wrapType2 {
  inherit src name;

  extraInstallCommands = ''
    mv $out/bin/${name} $out/bin/${pname}

    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=${pname}'
    cp -r ${appimageContents}/usr/share/icons $out/share
  '';

  meta = with lib; {
    description = "A Matrix Client based on Element with a more traditional instant messaging experience.";
    homepage = "https://schildi.chat/desktop/";
    license = licenses.asl20;
    maintainers = [ ];
    platforms = [ "x86_64-linux" ];
  };
}

```

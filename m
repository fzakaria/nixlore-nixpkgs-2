From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Cider
Date: Sun, 06 Mar 2022 08:23:26 +0000
Message-ID: <162683.c1059917685@nixpkgs.nixlore.dev>
In-Reply-To: <162683@nixpkgs.nixlore.dev>
References: <162683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162683#issuecomment-1059917685
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They ship an AppImage which I use in my own config packaged as follows:

```nix
{ appimageTools, lib, fetchurl }:

appimageTools.wrapType2 rec {
  pname = "cider";
  version = "unstable-2022-03-06";
  name = "${pname}-${version}";

  src = fetchurl {
    url = "https://1084-429851205-gh.circle-artifacts.com/0/%7E/Cider/dist/artifacts/Cider-1.3.1084.AppImage";
    sha256 = "jeTheWFULW55qd8EwmTXxaEP/MNUlaT99qVLFDxs3PI=";
  };

  extraInstallCommands = let
    contents = appimageTools.extract { inherit name src; };
  in ''
    mv $out/bin/${name} $out/bin/${pname}

    install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace 'Exec=AppRun' 'Exec=${pname}'
    cp -r ${contents}/usr/share/icons $out/share
  '';

  meta = with lib; {
    description = "A new look into listening and enjoying Apple Music in style and performance.";
    homepage = "https://github.com/ciderapp/Cider";
    license = licenses.agpl3;
    platforms = [ "x86_64-linux" /* ... */ ];
  };
}
```

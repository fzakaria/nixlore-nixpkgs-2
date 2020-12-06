From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zettlr: 1.7.5 -> 1.8.7
Date: Sun, 06 Dec 2020 20:25:59 +0000
Message-ID: <106074.c739558508@nixpkgs.nixlore.dev>
In-Reply-To: <106074@nixpkgs.nixlore.dev>
References: <106074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106074#issuecomment-739558508
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann, I think it's a good idea to add `pandoc` and `latex` as dependencies since `Zettlr` uses them to export to pdf, html, odf, doc, etc. I did a little adaptation to your derivation but it's not adding `pandoc` neither `latex` into the `AppImage` `FHS`. Maybe it's necessary more adaptions:

```
{ appimageTools
, lib
, fetchurl
, gtk3
, gsettings-desktop-schemas
, withPandoc ? true
, pandoc
, haskellPackages
, withLatex ? true
, texlive
}:
let
  pname = "zettlr";
  version = "1.8.1";
  name = "${pname}-${version}";
  src = fetchurl {
    url = "https://github.com/Zettlr/Zettlr/releases/download/v${version}/Zettlr-${version}-x86_64.appimage";
    sha256 = "0r4w6jbhgs0z7shl44lr31j9n0x6j8nlj20shlmchwkf83wksffx";
  };
  appimageContents = appimageTools.extractType2 {
    inherit name src;
  };
in
appimageTools.wrapType2 rec {
  inherit name src;

  profile = ''
    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
  '';

  multiPkgs = null; # no 32bit needed
  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p)
    ++ lib.optional withPandoc [
    p.hello
    p.pandoc
    p.haskellPackages.pandoc-citeproc
  ]
    ++ lib.optional withLatex [
    p.texlive.combined.scheme-medium
  ];

  extraInstallCommands = ''
    mv $out/bin/{${name},${pname}}
    install -m 444 -D ${appimageContents}/Zettlr.desktop $out/share/applications/zettlr.desktop
    install -m 444 -D ${appimageContents}/Zettlr.png $out/share/icons/hicolor/512x512/apps/zettlr.png
    substituteInPlace $out/share/applications/zettlr.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
  '';

  meta = with lib; {
    description = "A markdown editor for writing academic texts and taking notes";
    homepage = "https://www.zettlr.com";
    platforms = [ "x86_64-linux" ];
    license = licenses.gpl3;
    maintainers = with maintainers; [ tfmoraes ];
  };
}
```

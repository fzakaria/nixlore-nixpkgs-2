From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.5.4 -> 0.5.7
Date: Thu, 27 Jan 2022 14:16:39 +0000
Message-ID: <152790.c1023255761@nixpkgs.nixlore.dev>
In-Reply-To: <152790@nixpkgs.nixlore.dev>
References: <152790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152790#issuecomment-1023255761
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW here's the derivation I'm using:
```nix
logseq = pkgs.stdenv.mkDerivation rec {
  pname = "logseq";
  version = "0.5.9";
  name = "${pname}-${version}";
  src = pkgs.fetchurl {
    url = "https://github.com/logseq/logseq/releases/download/${version}/logseq-linux-x64-${version}.AppImage";
    sha256 = "12bkc54wbk9lcfxss94pp4c7ynxrx5hlj8jyc9i4kda0v6yalyp4";
    name = "${name}.AppImage";
  };

  appimageBin = pkgs.appimageTools.wrapType2 { inherit name src; };
  appimageContents = pkgs.appimageTools.extract { inherit name src; };

  dontUnpack = true;

  installPhase = ''
    mkdir -p $out/bin $out/share/${pname} $out/share/applications
    cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
    cp -a ${appimageContents}/Logseq.desktop $out/share/applications/${pname}.desktop
    cp -a ${appimageBin}/bin/${name} $out/bin/${pname}

    substituteInPlace $out/share/applications/${pname}.desktop \
      --replace Exec=Logseq Exec=${pname} \
      --replace Icon=Logseq Icon=$out/share/${pname}/resources/app/icons/logseq.png
  '';
};
```
It fixes https://github.com/logseq/logseq/issues/3132 and https://github.com/logseq/logseq/issues/3131 by using the packaged binary directly instead of trying to be clever with our own electron etc.

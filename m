From: "ivvil" <ivvil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: veyon
Date: Mon, 02 Oct 2023 08:14:58 +0000
Message-ID: <257501.c1742583285@nixpkgs.nixlore.dev>
In-Reply-To: <257501@nixpkgs.nixlore.dev>
References: <257501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257501#issuecomment-1742583285
X-GitHub-Login: ivvil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have gotten this far, but I don´t know how to properly wrap a Qt app

```
{ lib, fetchFromGitHub, cmake, stdenv, xorg, libfakekey, libjpeg, zlib, openssl, lzo, openldap, cyrus_sasl, wrapQtAppsHook }:

mkDerivation rec {
  pname = "veyon";
  version = "4.8.2";

  src = fetchFromGitHub {
    owner = "veyon";
    repo = "veyon";
    rev = "a8d6161687896c2aed8103771b3e3bf037a8d0fb";
    hash = "sha256-dfydh1wOcQaZUIHqLtmulBauZwsRRtyi052mNmCJES8=";
  };

  buildInputs = [ xorg.libXext xorg.libXtst xorg.libXinerama xorg.libXcursor xorg.libXrandr xorg.libXdamage xorg.libXcomposite xorg.libXfixes libfakekey libjpeg zlib openssl lzo openldap cyrus_sasl ];
  nativeBuildInputs = [ cmake wrapQtAppsHook ];

  qtWrapperArgs = [ ''--prefix PATH : /bin/veyon'' ];

  buildPhase = ''
    cmake
    make
  '';

}
```

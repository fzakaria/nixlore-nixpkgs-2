From: "zer0-star" <zer0-star@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: fcitx5-skk
Date: Fri, 08 Apr 2022 14:13:52 +0000
Message-ID: <167872.c1092906814@nixpkgs.nixlore.dev>
In-Reply-To: <167872@nixpkgs.nixlore.dev>
References: <167872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167872#issuecomment-1092906814
X-GitHub-Login: zer0-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a package anyhow, but I'm not sure if it is OK.

```nix
{ lib
, stdenv
, fetchFromGitHub

, fcitx5
, fcitx5-qt

, cmake
, extra-cmake-modules
, gettext
, gcc
, pkg-config

, qt5

, libskk
, skk-dicts

, enableQt ? false
}:

stdenv.mkDerivation rec {
  pname = "fcitx5-skk";
  version = "5.0.11";

  src = fetchFromGitHub {
    owner = "fcitx";
    repo = pname;
    rev = version;
    sha256 = "1a7ma5d835vss8396cr8gx1mf4z6gc5262rbiq51si7ga4mwm5ws";
  };

  cmakeFlags = [
    "-DENABLE_QT=${ toString enableQt }"
    "-DSKK_DEFAULT_PATH=${ skk-dicts }/share/SKK-JISYO.combined"
  ];

  nativeBuildInputs = [
    cmake
    extra-cmake-modules
    gettext
    gcc
    pkg-config
  ];

  buildInputs = [
    libskk
    fcitx5
    fcitx5-qt
  ] ++ lib.optional enableQt qt5.full;

  meta = with lib; {
    description = "fcitx5-skk is an input method engine for Fcitx5, which uses libskk as its backend.";
    homepage = "https://github.com/fcitx/fcitx5-skk";
    license = licenses.gpl3Plus;
    platforms = platforms.linux;
  };
}
```

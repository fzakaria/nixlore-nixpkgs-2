From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: katrain
Date: Fri, 26 Jan 2024 07:10:41 +0000
Message-ID: <192546.c1911589094@nixpkgs.nixlore.dev>
In-Reply-To: <192546@nixpkgs.nixlore.dev>
References: <192546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192546#issuecomment-1911589094
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to update the expression slightly:
```nix
{ python3Packages }:
with python3Packages;

let
  ffpyplayer = buildPythonPackage rec {
    pname = "ffpyplayer";
    version = "4.5.1";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-1V1UVj/PbDNFBbRdS2SCXyT6+1rPp6nkcsCOh39UkGk=";
    };

    nativeBuildInputs = with pkgs; [
      cython
      pkg-config
      pytest
    ];

    buildInputs = with pkgs; [
      SDL2
      ffmpeg_6-headless
    ];
  };

  # https://github.com/sanderland/katrain/issues/445
  kivymd = buildPythonPackage rec {
    pname = "kivymd";
    version = "0.104.1";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-ncvCy4r/3pyCVyGY/dsyyBTN1XJUoOSwDFOILbLI1qY=";
    };

    nativeBuildInputs = [
      #docutils
    ];

    propagatedBuildInputs = [
      kivy
    ];

    doCheck = false;
  };
in
buildPythonPackage rec {
  pname = "KaTrain";
  version = "1.14.0";

  src = fetchPypi {
    inherit pname;
    inherit version;
    hash = "sha256-gMZ8b3oB/WReaK6aN7yLU+ZegGHi/sJpgvshXuxqcf4=";
  };

  nativeBuildInputs = [
    #docutils
  ];

  # Seems to be an optional runtime dependency
  buildInputs = [
    # wl-clipboard-x11

    # xclip
    # xsel
  ];

  propagatedBuildInputs = [
    chardet
    numpy
    screeninfo
    urllib3

    ffpyplayer
    kivymd
  ];

  doCheck = false;
}
```

From: "jl1990" <jl1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: katrain
Date: Thu, 26 Dec 2024 20:51:05 +0000
Message-ID: <192546.c2563092265@nixpkgs.nixlore.dev>
In-Reply-To: <192546@nixpkgs.nixlore.dev>
References: <192546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192546#issuecomment-2563092265
X-GitHub-Login: jl1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to build it, although you need to configure katago manually on the settings etc. It would be nice if we find a way to link it to current katago in the system.

```nix
{ pkgs, ... }:
with pkgs;
let

  ffpyplayer = python3.pkgs.buildPythonPackage rec {
    pname = "ffpyplayer";
    version = "4.5.2";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-+a/9wS67pGSfEWlzueTgV9BnYbxjdYWUqR7IXxaHUv4=";
    };

    nativeBuildInputs = with pkgs.python312Packages; [
      cython
      pkg-config
      pytest
    ];

    buildInputs = with pkgs; [
      SDL2
      ffmpeg_6-headless
    ];
  };

  kivymd = python3.pkgs.buildPythonPackage rec {
    pname = "kivymd";
    version = "0.104.1";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-ncvCy4r/3pyCVyGY/dsyyBTN1XJUoOSwDFOILbLI1qY=";
    };
    
    propagatedBuildInputs = [ python3.pkgs.kivy ];

    doCheck = false;
  };

  katrain = python3.pkgs.buildPythonPackage rec {
    pname = "katrain";
    version = "1.15.0";
    pyproject = true;
    src = fetchFromGitHub {
      owner = "sanderland";
      repo = "katrain";
      rev = "refs/tags/v${version}";
      sha256 = "sha256-Ii52mtuTVrQg+ziSGE4yi8En2ZYKBO03OS48fj2Pfec=";
    };
    build-system = [ python3.pkgs.poetry-core ];
    nativeBuildInputs = with python3.pkgs; [
      poetry-core
      poetry-dynamic-versioning
    ];

    propagatedBuildInputs = with python3.pkgs; [
      chardet
      docutils
      ffpyplayer
      kivy
      kivymd
      screeninfo
      urllib3
      numpy
      xclip
      xsel
      wl-clipboard-x11
    ];
  };

in
{
  home.packages = [
    katrain
  ];
}
```

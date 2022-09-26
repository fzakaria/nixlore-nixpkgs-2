From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: katrain
Date: Mon, 26 Sep 2022 17:31:51 +0000
Message-ID: <192546.c1258382815@nixpkgs.nixlore.dev>
In-Reply-To: <192546@nixpkgs.nixlore.dev>
References: <192546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192546#issuecomment-1258382815
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice to see someone else using KaTrain. Here's a nix file I used for KaTrain, in case it helps with anybody trying to package it or something:
```nix
{ python39Packages }:
with python39Packages;

let
  ffpyplayer = buildPythonPackage rec {
    pname = "ffpyplayer";
    version = "4.3.5";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-vmsJLjFEaDD7EHOVXQQgplEJUtBo2nDmFjrXRCDw5DQ=";
    };

    nativeBuildInputs = with pkgs; [
      pkg-config
      cython
    ];

    buildInputs = with pkgs; [
      SDL2
      ffmpeg
    ];

    doCheck = false;
  };

  kivy2_1_0 = kivy.overrideAttrs (old: rec {
    version = "2.1.0";

    src = fetchPypi {
      pname = "Kivy";
      inherit version;
      hash = "sha256-Ohbzujtw1eeUPX7lxMu9UrxGdfONpL8rMAXBY51sBLM=";
    };

    patches = [ ];
  });

  kivymd = buildPythonPackage rec {
    pname = "kivymd";
    version = "0.104.1";

    src = fetchPypi {
      inherit pname;
      inherit version;
      hash = "sha256-ncvCy4r/3pyCVyGY/dsyyBTN1XJUoOSwDFOILbLI1qY=";
    };

    propagatedBuildInputs = [
      kivy2_1_0
      pillow
    ];

    doCheck = false;
  };
in
buildPythonPackage rec {
  pname = "KaTrain";
  version = "1.11.2";

  src = fetchPypi {
    inherit pname;
    inherit version;
    hash = "sha256-8gEkjvYVZUF3w3uVsrpp87PNIr/W+/ue0DCNKxQ1Wcw=";
  };

  propagatedBuildInputs = [
    chardet
    ffpyplayer
    kivymd
    numpy
    screeninfo
    urllib3
  ];

  doCheck = false;
}
```

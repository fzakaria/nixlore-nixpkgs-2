From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Hydrus Network
Date: Sat, 29 Aug 2020 19:19:25 +0000
Message-ID: <96572.c683331866@nixpkgs.nixlore.dev>
In-Reply-To: <96572@nixpkgs.nixlore.dev>
References: <96572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96572#issuecomment-683331866
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't look like it works, but it's what I have:
```nix
#waiting on https://github.com/NixOS/nixpkgs/issues/54235
{nixpkgs ? import <nixpkgs>}:

with nixpkgs;

let
  hydrus-git = pkgs.fetchFromGithub {
    owner = "hydrusnetwork";
    repo = "hydrus";
    rev = "99478235dc05e151c464c47fbdcbea78a0ecc44a";
    sha256 = "0";
    };
in
  pkgs.python37.withPackages (pkgs: with pkgs; [
    beautifulsoup4 html5lib lxml nose numpy opencv-python six Pillow psutil PyOpenSSL PyYAML requests Send2Trash service_identity twisted
    #optionals#TODO
    lz4 pylzma pysocks matplotlib 
    #builds #mock httmock pyinstaller
    ])
```
It's probably worth looking into packaging it with poetry2nix now.
I know i definitely had hydrus working in some form. It may have just been pip. I'm not sure.

That "waiting on" is done now because wxPython 4 is packaged.

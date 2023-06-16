From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.buildNpmPackage fails to build registry correctly
Date: Fri, 16 Jun 2023 03:02:26 +0000
Message-ID: <225586.c1594022106@nixpkgs.nixlore.dev>
In-Reply-To: <225586@nixpkgs.nixlore.dev>
References: <225586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225586#issuecomment-1594022106
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue with this derivation, on `nixos-unstable`:

```nix
{ fetchFromGitHub, buildNpmPackage }:

buildNpmPackage rec {
  pname = "mushroom";
  version = "2.7.1";

  src = fetchFromGitHub {
    owner = "piitaya";
    repo = "lovelace-${pname}";
    rev = "v${version}";
    hash = "sha256-KxPB8h/8VOzltMynV/Rzg2yoRgEnnWuNCw/hyUHPnFY=";
  };

  npmDepsHash = "";

  installPhase = ''
    mkdir $out
    cp -r dist/* $out
  '';
}
```

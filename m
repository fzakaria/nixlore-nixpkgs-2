From: "basile-henry" <basile-henry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reproducible setuptools
Date: Tue, 17 Nov 2020 10:24:17 +0000
Message-ID: <104009.c728835238@nixpkgs.nixlore.dev>
In-Reply-To: <104009@nixpkgs.nixlore.dev>
References: <104009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104009#issuecomment-728835238
X-GitHub-Login: basile-henry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building it once on darwin is indeed sufficient to check if the tar command works. Thanks for checking that :+1:

I just wanted to check for myself if `--check` recursed or not and as you said it does not:
```
➜ cat test.nix
let pkgs = import <nixpkgs> {};

    not-deterministic = pkgs.stdenv.mkDerivation {
      name = "date";
      buildPhase = ''
        mkdir $out
        date > $out/date
      '';
      phases = [ "buildPhase" ];
    };
in
pkgs.stdenv.mkDerivation {
  name = "test";
  src = not-deterministic;
  buildPhase = ''
    mkdir $out
    cp date $out/date
  '';
  phases = [ "unpackPhase" "buildPhase" ];
}

➜ nix-build test.nix
/nix/store/sf7p5x1wr070vkg668dlndlfjhl83mbk-test

➜ nix-build test.nix --check
checking outputs of '/nix/store/53ryaaxhd4xd8bs4jh3rm3i0dbxf9fdf-test.drv'...
unpacking sources
unpacking source archive /nix/store/q3dnl180w8b7pc8lm4j8k978jr872n8p-date
source root is date
building
/nix/store/sf7p5x1wr070vkg668dlndlfjhl83mbk-test

➜ cat $(nix-build test.nix)/date
Tue Nov 17 10:17:21 UTC 2020
```

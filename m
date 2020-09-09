From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an "addPackages" utility to python buildEnv
Date: Wed, 09 Sep 2020 05:34:17 +0000
Message-ID: <97467.c689315186@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-689315186
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am against adding this to `withPackages` because this can already be done with `buildEnv`. `withPackages` is meant as just a light interface to be typically used. If it does not suffices, one should use `buildEnv` directly.

```nix
with import (fetchTarball "channel:nixos-20.03") {};

with python3.pkgs;

let
  #env = python3.buildEnv.override {
  #  extraLibs = [ pytest ];
  #};
  env = python3.withPackages(ps: with ps; [ pytest ]);  # Equivalent to the commented `buildEnv.override`
  env2 = env.override (old: {
    extraLibs = old.extraLibs ++ [ numpy ];
  });
in env2
```

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Mon, 22 Mar 2021 18:51:13 +0000
Message-ID: <117065.c804309734@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-804309734
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, change

Correct, I missed you already set `self`.

> Should I change one of them?

So, this is messy. Turns out its actually the `pkgs` passed into `/home/freddy/Code/libraries/nixpkgs/pkgs/development/interpreters/python/default.nix`.

```
mypython = let
  stdenv = pkgs.llvmPackages_latest.stdenv;
  interpreters = pkgs.pythonInterpreters.override {
    pkgs = pkgs // {inherit stdenv};
  };
in interpreters.python38 # if it is 3.8 you want

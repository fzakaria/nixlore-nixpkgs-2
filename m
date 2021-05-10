From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fetchdocker call signature
Date: Mon, 10 May 2021 17:10:48 +0000
Message-ID: <122248.c836984332@nixpkgs.nixlore.dev>
In-Reply-To: <122248@nixpkgs.nixlore.dev>
References: <122248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122248#issuecomment-836984332
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is there no eval error?

There is:

```sh-session
$ nix-instantiate nixos/tests/hocker-fetchdocker 
error: anonymous function at .../pkgs/build-support/fetchdocker/generic-fetcher.nix:1:1 called without required argument 'stdenv'

       at .../pkgs/build-support/fetchdocker/fetchDockerLayer.nix:4:5:

            3|   generic-fetcher =
            4|     import ./generic-fetcher.nix pkgargs;
             |     ^
            5| in
(use '--show-trace' to show detailed location information)
```

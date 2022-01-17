From: "skogsbrus" <skogsbrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package conflict: python packages & docker-compose
Date: Mon, 17 Jan 2022 14:15:45 +0000
Message-ID: <155373.c1014591441@nixpkgs.nixlore.dev>
In-Reply-To: <155373@nixpkgs.nixlore.dev>
References: <155373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155373#issuecomment-1014591441
X-GitHub-Login: skogsbrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I see the same behaviour if I change the shell file like so:

1.
```
let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  buildInputs = [
    pkgs.python39Packages.psycopg2
    pkgs.docker-compose
  ];
}
```
or use `nix-shell -p`:
2.
```
nix-shell -p python39Packages.psycopg2 docker-compose
```
So I think that rules out any configuration error on my part?

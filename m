From: "haroldcarr" <haroldcarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`ormolu-0.5.0.1`_broken_=E2=80=A6?=
Date: Mon, 16 Jan 2023 17:04:28 +0000
Message-ID: <209397.c1384333616@nixpkgs.nixlore.dev>
In-Reply-To: <209397@nixpkgs.nixlore.dev>
References: <209397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209397#issuecomment-1384333616
X-GitHub-Login: haroldcarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last night I helped a friend get setup using GHC via [devenv.sh](https://devenv.sh/).
We used this `devenv.nix` file (that works for me):
```
{ pkgs, ... }:

{
  packages = [ pkgs.ghc
               pkgs.git
               pkgs.haskell-language-server
               pkgs.hlint
               pkgs.stylish-haskell
             ];

  languages.haskell.enable = true;
  languages.nix.enable     = true;
}
```
We got the "ormolu cycle".  Ugh.

In our case, the workaround was for me to have him delete his `devenv.lock` file and replace it with mine (which points to older stuff).

But this means anyone trying GHC via devenv is going to hit this.
Not a good first look.

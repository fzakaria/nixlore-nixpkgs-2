From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Mon, 26 Sep 2022 19:07:12 +0000
Message-ID: <168064.c1258482413@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1258482413
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be closed with https://github.com/NixOS/nixpkgs/pull/191987.

I successfully checked `ghc8107` with nix shell
```haskell
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  buildInputs = with pkgs.haskell.packages.ghc8107; [
    cabal-install
    ghc
    haskell-language-server
  ];
}
```
And I am using `ghc924` in projects, and all is working well! I can not say anything about `ghc902` nor `ghc942`.

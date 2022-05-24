From: "svobot" <svobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Tue, 24 May 2022 08:22:17 +0000
Message-ID: <168064.c1135561327@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1135561327
X-GitHub-Login: svobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was unable to get the `hlint` and `fourmolu` plugins working even with @maralorn's fixes. I tried making a dev shell with this flake:
```
{
  inputs.nixpkgs.url = github:NixOS/nixpkgs/haskell-updates;

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux.haskell.packages.ghc8107;
    in {
      devShell.x86_64-linux = pkgs.shellFor {
        packages = p: [];
        nativeBuildInputs = with pkgs; [
            cabal-install
            ghc
            ghcid
            haskell-language-server
          ];
      };
    };
}
```
(I've also tried the `nixpkgs-unstable` branch which should have the fixes merged now.) Am I doing something wrong?

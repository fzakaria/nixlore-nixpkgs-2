From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary of Haskell package Ormolu is not linked into Haskell environment
Date: Thu, 25 Feb 2021 09:38:43 +0000
Message-ID: <113684.c785758991@nixpkgs.nixlore.dev>
In-Reply-To: <113684@nixpkgs.nixlore.dev>
References: <113684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113684#issuecomment-785758991
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks, I changed the expression to
```
  # Haskell executables.
  home.packages = with pkgs.haskell.packages.ghc8104; [
        cabal-install
        graphmod
        haskell-language-server
        headroom
        hlint
        ormolu
        stack
        weeder
        xmobar
        yesod-bin
      ];
```
And ormolu is available.

To be consistent, one should probably remove the `fourmolu` and other binaries also when using `ghcWithPackages`. Feel free to close the issue in any case.

From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Fri, 02 Jul 2021 13:22:28 +0000
Message-ID: <127438.c872995023@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-872995023
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this error:
```
$ nix -L build nixpkgs#haskell.packages.ghc901.haskell-language-server
error: attribute 'hlint_3_3_0' missing

       at /nix/store/b50frxkg7qzhsiinp6bd45n20jy1hjl2-source/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix:109:11:

          108|   # hlint 3.3 needs a ghc-lib-parser newer than the one from stackage
          109|   hlint = super.hlint_3_3_0.overrideScope (self: super: {
             |           ^
          110|     ghc-lib-parser = overrideCabal self.ghc-lib-parser_9_0_1_20210324 {
(use '--show-trace' to show detailed location information)
```
`git blame` points to a5052e1c6eac15370409f0bf7ba0641c1f43c487

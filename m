From: "samhh" <samhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run test with raw-strings-qq - GHC 8.10.7, nixpkgs unstable
Date: Fri, 22 Apr 2022 13:19:03 +0000
Message-ID: <169332.c1106507877@nixpkgs.nixlore.dev>
In-Reply-To: <169332@nixpkgs.nixlore.dev>
References: <169332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1106507877
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just jump into the shell in https://github.com/NixOS/nixpkgs/issues/169332#issuecomment-1104650545 and try running `cabal build` with commits from Nixpkgs between 21.11 and current `master`.

That was my first thought but it still fails for me with the following (a recent revision in `nixos-21.11`). I'm very new to Nix though, maybe there's an obvious mistake I'm making?:

```nix
let
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/9887f024766aa27704d1f89f623efd1d063da92a.tar.gz";
    sha256 = "151rgnr2ip5i4fk7hllirk0gchwavgca6bk4cqk7agxr4j1pnqgf";
  }) {};

in pkgs.mkShell {
  buildInputs = with pkgs; [
    haskell.compiler.ghc8107
    haskell.packages.ghc8107.cabal-install
  ];
}
```

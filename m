From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fix idris with megaparsec override
Date: Mon, 22 Feb 2021 21:15:27 +0000
Message-ID: <114005.c783679507@nixpkgs.nixlore.dev>
In-Reply-To: <114005@nixpkgs.nixlore.dev>
References: <114005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114005#issuecomment-783679507
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, seems like the instructions are outdated, sorry, I've never tried this myself actually. I'll try to make a PR updating the instructions later.

I managed to get this working like this:

```
git clone https://github.com/NixOS/cabal2nix.git
cd cabal2nix

ln -s $HOME/src/nix/nixpkgs nixpkgs # my local nixpkgs
cd nixpkgs
gh checkout pr 114005  # get your pr
cd ..

git clone https://github.com/commercialhaskell/all-cabal-hashes.git --branch hackage hackage

cabal2nix --shell . > shell.nix # get a dev environment with cabal2nix installled from nixpkgs
nix-shell
nix-shell> cabal v2-build
nix-shell> ./update-nixpkgs.sh # push fails for me because it's your branch
cd nixpkgs
env NIXPKGS_ALLOW_BROKEN=1 nix-build -A haskellPackages.idris # works!
```

Note also that I had to use `NIXPKGS_ALLOW_BROKEN=1` because `idris` is still marked as broken in `configuration-hackage2nix.yaml`. This can easily be fixed, you just have to remove idris from the appropriate list in there!

~~PS: as of writing this idris hasn't compiled yet, but I think no resolver errors is a positive sign :)~~

This reveals the following additional error:

```
[ 58 of 115] Compiling Idris.Output     ( src/Idris/Output.hs, dist/build/Idris/Output.o, dist/build/Idris/Output.dyn_o )

src/Idris/Output.hs:44:1: error:
    Could not find module ‘System.Console.Haskeline.MonadException’
    Perhaps you meant
      System.Console.Haskeline.Completion (from haskeline-0.8.0.1)
      System.Console.Haskeline.Monads
      System.Console.Haskeline.Command.Completion
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
44 | import System.Console.Haskeline.MonadException (MonadException(controlIO),
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
```

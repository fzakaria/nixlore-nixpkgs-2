From: "bradrn" <bradrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Libraries_built_with_GHCJS_aren=E2=80=99t_registered_in_nix-she?= =?utf-8?q?ll?=
Date: Mon, 04 Oct 2021 13:31:16 +0000
Message-ID: <140583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140583
X-GitHub-Login: bradrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider the following minimal project: https://github.com/bradrn/haskell-nix-test. It uses GHC 8.10.7 and depends on `finite-typelits`, a library which would not normally be found in a typical installation. When I run Cabal inside `nix-shell`, I get this:

```
$ cabal configure
'cabal.project.local' already exists, backing it up to 'cabal.project.local~'.
Resolving dependencies...
Build profile: -w ghc-8.10.7 -O1
In order, the following would be built (use -v for more details):
 - haskell-nix-test-0.1.0.0 (exe:haskell-nix-test) (first run)
```

[As expected](https://haskell4nix.readthedocs.io/nixpkgs-users-guide.html#how-to-build-a-stand-alone-project), I do not need to rebuild `finite-typelits`. It was built when I first ran Nix on this project, and is now registered in a place where GHC can find it:

```
$ ghci
GHCi, version 8.10.7: https://www.haskell.org/ghc/  :? for help
Prelude> :m + Data.Finite
Prelude Data.Finite> :t finite
finite :: GHC.TypeNats.KnownNat n => Integer -> Finite n
```

However, this suddenly stops working when I switch to GHCJS. As soon as I switch the compiler from `ghc8107` to `ghcjs` in the Nix derivations, Cabal can no longer find the dependency `finite-typelits`, and tries to download and rebuild it:

```
$ cabal configure --with-compiler ghcjs
'cabal.project.local' already exists, backing it up to
'cabal.project.local~0'.
Resolving dependencies...
Build profile: -w ghc-8.10.7 -O1
In order, the following would be built (use -v for more details):
 - finite-typelits-0.1.4.2 (lib) (requires download & build)
 - haskell-nix-test-0.1.0.0 (exe:haskell-nix-test) (first run)
```

This is the case in larger programs as well. It would appear that dependencies built with GHCJS through Nix are wrongly not found by Cabal, unlike all other versions of GHC.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140583

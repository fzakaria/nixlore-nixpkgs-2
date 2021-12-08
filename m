From: "rignet-bicteg" <rignet-bicteg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [aarch64]: haskellPackages.shellFor local hoogle index fails
Date: Wed, 08 Dec 2021 11:21:09 +0000
Message-ID: <96004.c988725939@nixpkgs.nixlore.dev>
In-Reply-To: <96004@nixpkgs.nixlore.dev>
References: <96004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96004#issuecomment-988725939
X-GitHub-Login: rignet-bicteg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting something similar for quickcheck:

```
[1 of 1] Compiling Main             ( tests/GShrinkExample.hs, dist/build/test-quickcheck-gshrink/test-quickcheck-gshrink-tmp/Main.o,
Linking dist/build/test-quickcheck-gshrink/test-quickcheck-gshrink ...
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
Running 8 test suites...
Test suite test-quickcheck: RUNNING...
Test suite test-quickcheck: PASS
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck.log
Test suite test-quickcheck-gcoarbitrary: RUNNING...
Test suite test-quickcheck-gcoarbitrary: PASS
Test suite logged to:
dist/test/QuickCheck-2.14.2-test-quickcheck-gcoarbitrary.log
Test suite test-quickcheck-split: RUNNING...
Test suite test-quickcheck-split: PASS
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck-split.log
Test suite test-quickcheck-generators: RUNNING...
Test suite test-quickcheck-generators: PASS
Test suite logged to:
dist/test/QuickCheck-2.14.2-test-quickcheck-generators.log
Test suite test-quickcheck-terminal: RUNNING...
=== prop_terminal from tests/Terminal.hs:64 ===
*** Failed! Falsified (after 6 tests and 5 shrinks):
[PutTemp "\n"]
putTemp erased

test-quickcheck-terminal: user error (Pattern match failure in 'do' block at tests/Terminal.hs:94:11-14)

Test suite test-quickcheck-terminal: FAIL
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck-terminal.log
Test suite test-quickcheck-monadfix: RUNNING...
Test suite test-quickcheck-monadfix: PASS
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck-monadfix.log
Test suite test-quickcheck-misc: RUNNING...
Test suite test-quickcheck-misc: PASS
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck-misc.log
Test suite test-quickcheck-gshrink: RUNNING...
Test suite test-quickcheck-gshrink: PASS
Test suite logged to: dist/test/QuickCheck-2.14.2-test-quickcheck-gshrink.log
7 of 8 test suites (7 of 8 test cases) passed.
```

With my `shell.nix` being:

```
let
  sources = import ./nix/sources.nix {};
  pkgs = import sources.nixpkgs {};
  ghcEnv = pkgs.haskell.packages.ghc921.ghcWithHoogle (
    ps: with ps; [
      text 
      # split
    ]
  );
in
pkgs.stdenv.mkDerivation {
  name = "advent-of-code";
  buildInputs = [ ghcEnv pkgs.hlint ];
  shellHook = "eval $(egrep ^export ${ghcEnv}/bin/ghc)";
}
```

Related to https://gitlab.haskell.org/ghc/ghc/-/issues/20594

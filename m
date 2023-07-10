From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.rest-rewrite: fix tests
Date: Mon, 10 Jul 2023 03:46:12 +0000
Message-ID: <240235.c1628070490@nixpkgs.nixlore.dev>
In-Reply-To: <240235@nixpkgs.nixlore.dev>
References: <240235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240235#issuecomment-1628070490
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I merged in https://github.com/NixOS/cabal2nix/pull/605, updated cabal2nix in nixpkgs, and regenerated the expression for `rest-rewrite` in 1b36ac8eec5, which is in https://github.com/NixOS/nixpkgs/pull/240387.  However, when I try to build it, the tests are now failing:

```console
$ NIXPKGS_ALLOW_BROKEN=1 nix-build -A haskellPackages.rest-rewrite
this derivation will be built:
  /nix/store/srwh5y2skdv9ix3vj6k5c41kgyvj4cqa-rest-rewrite-0.4.1.drv
building '/nix/store/srwh5y2skdv9ix3vj6k5c41kgyvj4cqa-rest-rewrite-0.4.1.drv'...
setupCompilerEnvironmentPhase
...
[10 of 11] Compiling WQO              ( test/WQO.hs, dist/build/test-rest/test-rest-tmp/WQO.o )
[11 of 11] Compiling Main             ( test/Test.hs, dist/build/test-rest/test-rest-tmp/Main.o )
[12 of 12] Linking dist/build/test-rest/test-rest
running tests
Running 2 test suites...
Test suite rest: RUNNING...
s₁ ∩ s₀ → ∅
Z ∩ (X ∪ Y) → (Z ∩ X) ∪ (Z ∩ Y)
X ∩ X → X
X ∪ (Y ∪ Z) → (X ∪ Y) ∪ Z
(X ∪ Y) ∪ Z → X ∪ (Y ∪ Z)
(X ∪ Y) ∩ Z → (X ∩ Z) ∪ (Y ∩ Z)
X ∩ ∅ → ∅
Z ∪ (X ∩ Y) → (Z ∪ X) ∩ (Z ∪ Y)
X ∪ X → X
(X ∩ Y) ∪ Z → (X ∪ Z) ∩ (Y ∪ Z)
X ∪ ∅ → X
REST run completed, in 0.01201661s
Drawing graph
rest: graphs/fig4.dot: withFile: does not exist (No such file or directory)
Test suite rest: FAIL
Test suite logged to: dist/test/rest-rewrite-0.4.1-rest.log
Test suite test-rest: RUNNING...
...
```

Maybe a test file that isn't included in the sdist?

@tbidne Would you be able to take a look at this?

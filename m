From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Fri, 23 Jun 2023 12:18:34 +0000
Message-ID: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apologies if I am posting this in the wrong place - outside of maintaining the Haskell Tool Stack (Stack) project I am not a Nix user or a Docker user.

`hsc2hs` is a preprocessor executable that [comes with GHC](https://downloads.haskell.org/~ghc/9.4.5/docs/users_guide/utils.html#writing-haskell-interfaces-to-c-code-hsc2hs). It produces a C program from an `*.hsc` file that GHC compiles to an executable named `*_hsc_make`, that produces Haskell code when it is run.

In a Docker container, with Alpine Linux 3.17.2, `pkgsMusl.haskell.compiler.ghc927` works fine. However, a change to `pkgsMusl.haskell.compiler.ghc945` (with Alpine Linus 3.18.2) seems to result in the executable produced by `hsc2hs` generating a segmentation fault when it is run.

The 'official' build of GHC 9.4.5 - https://downloads.haskell.org/~ghc/9.4.5/ghc-9.4.5-x86_64-alpine3_12-linux-static-int_native.tar.xz - outside of a Docker container, does not exhibit the same `hsc2hs` problem (but it has different problems - with Template Haskell - https://gitlab.haskell.org/ghc/ghc/-/issues/23043#note_506034).

### Steps To Reproduce
I've created a respository with a small Haskell package `hsc2hs-test` that illustrates the problem in its CI:  https://github.com/mpilgrem/alpine-haskell-stack-test. Its dependency `clock` is a small package that makes use of `hsc2hs`. The log in the failed CI job `Test CI (9.4.5)` shows the problem. (`Clock_hsc_make` is the name of executable created by `hsc2hs`.)

### Expected behavior
`hsc2hs` with `pkgsMusl.haskell.compiler.ghc945` works, as it did with `pkgsMusl.haskell.compiler.ghc945`.

### Additional context
The Docker image used is created here: https://github.com/fpco/alpine-haskell-stack. The `ghc-musl.nix` creates image `psibi/alpine-haskell-stack:v3`. The `Dockerfile` adds things to it. The `justfile` builds what is now image `ghcr.io/fpco/alpine-haskell-stack:9.4.5`.

This first came to light here: https://github.com/commercialhaskell/stack/pull/6161. The (unrelated) Template Haskell problem with the 'official' GHC 9.4.5 build is discussed here: https://gitlab.haskell.org/ghc/ghc/-/issues/23043#note_506034.

### Notify maintainers

I am in doubt, but I see `jobs.pkgsMusl.haskell.compiler.ghc` appears in `nixpkgs/pkgs/top-level
/release-haskell.nix` and @sternenseemann and @cdepillabout have committed to that file recently.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I am not a Nix user.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239357

From: "zwilias" <zwilias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal repl with `-fobject-code` on M1 broken
Date: Sat, 02 Apr 2022 08:53:08 +0000
Message-ID: <166911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166911
X-GitHub-Login: zwilias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running `cabal repl` with `-fobject-code` and running any code leads to strange "missing file: [..]/lib/settings" error, but only on aarch64-darwin.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Clone https://github.com/zwilias/cabal-repl-m1-repro
2. `direnv allow`
3. `cabal repl --repl-options='-fobject-code'`
4. `Main.main`
```
Missing file: /nix/store/cvcqjx3pdslvw4p21p9nf4pij2m60gw4-ghc-8.10.7/lib/ghc-8.10.7/lib/settings
*** Exception: ExitFailure 1
```
### Expected behavior

`"Hello, Haskell!"`

### Additional context

- This does work on other architectures
- GHC version doesn't seem to matter, same issue occurs with 9.2.1
- The actual error seems a bit funny, as if `-B` wasn't set properly
- Setting the super secret `_GHC_TOP_DIR` variable manually results in... a different error:
```
$ _GHC_TOP_DIR=/nix/store/cvcqjx3pdslvw4p21p9nf4pij2m60gw4-ghc-8.10.7/lib/ghc-8.10.7 cabal repl --repl-options='-fobject-code'
> Main.main
<interactive>: no input files
Usage: For basic information, try the `--help' option.
*** Exception: ExitFailure 1
```
### Notify maintainers
@peti

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `""`
 - channels(ilias): `""`
 - nixpkgs: `/nix/store/zlcqhgq592ffj2k145q7k5vbg51vm106-v5ijr9q40jny9fr6i8q9859qsdagh0s5-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166911

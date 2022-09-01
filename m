From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-install can't link pandoc-types
Date: Thu, 01 Sep 2022 19:08:28 +0000
Message-ID: <189336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189336
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Today I ran `sudo nixos-rebuild switch --upgrade`, and suddenly none of the pandoc filters that I have developed will build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. In an empty directory, create a simple Haskell program that uses `pandoc-types`.

```console
❯ cat Main.hs
module Main where

import qualified Text.Pandoc      as P
import Text.Pandoc.JSON            (toJSONFilter)

formatColumns :: P.Block -> P.Block
formatColumns = id

main :: IO ()
main = toJSONFilter formatColumns
```

2. Create a simple cabal file.

```console
❯ cat cabal-pandoc-issue.cabal
cabal-version:      3.0
name:               cabal-pandoc-issue
version:            0.1.0.0
category:           Text
build-type:         Simple
extra-doc-files:    CHANGELOG.md

executable cabal-pandoc-issue
    main-is:          Main.hs
    build-depends:
        base ^>=4.15.1.0,
        pandoc,
        pandoc-types
    default-language: Haskell2010
```

3. Try to build the program.

```console
❯ nix-shell -p "haskellPackages.ghcWithPackages (p: [p.pandoc p.pandoc-types])"

❯ cabal build
Resolving dependencies...
Build profile: -w ghc-9.0.2 -O1
In order, the following will be built (use -v for more details):
 - cabal-pandoc-issue-0.1.0.0 (exe:cabal-pandoc-issue) (first run)
Configuring executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Preprocessing executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Building executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
[1 of 1] Compiling Main             ( Main.hs, /home/amy/cabal-pandoc-issue/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue-tmp/Main.o )
Linking /home/amy/cabal-pandoc-issue/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue ...
/nix/store/bbgmrb37psjkkpxly60zg9w56sfyszrq-pandoc-types-1.22.2.1/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/pandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs/libHSpandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs.a(Definition.o)(.text..Lr1pVA_info+0x22): error: relocation overflow: reference to local symbol 833 in /nix/store/bbgmrb37psjkkpxly60zg9w56sfyszrq-pandoc-types-1.22.2.1/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/pandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs/libHSpandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs.a(Definition.o)
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
```

### Expected behavior

Cabal-install should be able to link this.

### Screenshots
Not applicable.

### Additional context
Not applicable.

### Notify maintainers

@sternenseemann 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11pre405311.97747d3209e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189336

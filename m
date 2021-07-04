From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC does not build with musl (ZuriHac 2021 edition)
Date: Sun, 04 Jul 2021 15:19:29 +0000
Message-ID: <129247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129247
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this issue I'm writing up 3 problems that broke GHC on `musl` (e.g. `pkgsMusl.ghc`, and all of [`static-haskell-nix`](https://github.com/nh2/static-haskell-nix/) on current nixpkgs) during the last half year.

We started investigating these at [ZuriHac](https://zfoh.ch/zurihac2021/), but didn't get to the bottom; with some more weekends sunk into it, I've now figured them out.

The key problems:

1. **GHC bootstrap binaries segfault on musl** ([link](https://github.com/NixOS/nixpkgs/issues/118731))
2. **```check_match: Assertion `version->filename == NULL``` error** due to mismatching versions of `ncurses` in the GHC bindists ([link](https://github.com/NixOS/nixpkgs/issues/85924))
3. **`ghc-8.6.5-binary.nix` compilation fails with `recompile with -fPIE`** (explained in this issue)

**The challenging part** about these problems are that they (and some fixes) were introduced in roughly the same time, such that one had to fix all 3 of them to actually get `pkgsMusl.ghc` to compile again, and making bisection much harder.

This meant that we were unable to make any real progress during [ZuriHac 2021](https://zfoh.ch/zurihac2021/), and a lot more contributor free time had to be spent to figure it out.

_lobby time:_

**An always-green Hydra that builds `pkgsMusl.ghc` would have saved multiple workdays of multiple people here.**

---

If you are interested in these topics, here is the table of contents of problems plus their fixes, with links to the detail investigations:

1. **GHC bootstrap binaries segfault on musl** (#118731)
    * I bisected this (writeup [here](https://github.com/NixOS/nixpkgs/issues/118731#issuecomment-873099795) to a musl change that suggests that our current way to use `glibc` bindists from GHC HQ, and patch `musl` in so that there are 2 different libcs used in the same program, [only worked out of luck so far](https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-873430006).
    * I plan to fix it by using the newer musl/Alpine based bindists from GHC HQ that exist for GHC > 8.10.
2. **`check_match: Assertion `version->filename == NULL` error due to mismatching versions of `ncurses` in the GHC bindists** (#85924)
    * Introduced by nixpkgs using a newer `ncurses`; fixed by #103183. Explained in there.
3. **`ghc-8.6.5-binary.nix` compilation fails with `recompile with -fPIE`**
    * A new issue introduced when nixpkgs started to enable [`"pie"` hardening](https://nixos.org/manual/nixpkgs/stable/#pie)  _for `musl` only_. Works fine for C, but [GHC cannot yet emit](https://gitlab.haskell.org/ghc/ghc/-/issues/19580) outputs that are ready for `pie` hardening.
    * Explained in detail in this issue.
    * Conflated by the fact that the nixpkgs manual doesn't make clear that `pie` hardening is disabled by default for `glibc`, because, the heading structure of that manual section is poor, making it easy to read it as part of the enabled-by-default hardening options.
    * I plan to fix it by disabling `pie` hardening for Haskell builds, but found is already done in `master` by https://github.com/NixOS/nixpkgs/commit/830ef6422f643d5c639fd79bca834c726787ec51 via PR #123682.

---

This issue can be closed when all above problems are addressed on nixpkgs `master`.

---

CC the people involved in these topics: @expipiplus1 @bgamari @nomeata @domenkozar @dtzWill @lunaris @NorfairKing @maralorn @sternenseemann

Special thanks to @aveltras and `tristanC` who helped me debug a lot during ZuriHac.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129247

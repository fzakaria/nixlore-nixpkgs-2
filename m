From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs has (SRI?) hashes that the Nix version in use on travis-ci (2.0.4) can't handle
Date: Sun, 31 May 2020 23:34:50 +0000
Message-ID: <89275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89275
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a travis-ci build break with `error: unknown hash algorithm ''` on a simple merge+squash+push of work that passed on May 27. I re-tried a job from a clean run and it also broke ([good @ nixpkgs-20.09pre226586.571212eb839](https://travis-ci.org/github/abathur/resholved/jobs/691941034), [bad @ nixpkgs-20.09pre227892.b27a19d5bf7](https://travis-ci.org/github/abathur/resholved/jobs/691941035)) so I did a little digging.

I suspected this had something to do with the dated Nix 2.0.4 (May 21 2018) and clever pointed me to the hashing/SRI change. Grepping the diff for `\bhash\b =` identified pip as the likely culprit (change in https://github.com/NixOS/nixpkgs/commit/193cdc77703f1635b3fb55f80086eb0211499def) with `hash = "sha256:0s9z72cpa15p2bp7zq1lid8k2ykrznfzjwpq5f41v3f30faraxg7";`, but I was a little confused at the format since I thought the SRI format only used a dash/hyphen.

(I later found a note about the legacy `<algo>:<hash>` format and [confirmed](https://travis-ci.org/github/abathur/resholved/jobs/693243447#L66) pip caused the break with a --show-trace build, but the main focus here is what I noticed while grepping. I don't have much context/history on this, so I'm just dumping what I found without much sense of which parts are/aren't problems.)

I'm not sure which (if any) combinations of the attribute name and hash format are supposed to be "in the wild" at this point (nor have I hand-validated each match) but `git grep -E "(sha256|hash) = \"sha256[:-]" -- "*.nix"` against master identified 52 instances in 51 files:

- 8x `hash = "sha256-..."`
- 10x `sha256 = "sha256-..."` (also spotted a `cargoSha256 = "sha256-..."`, not included in these numbers)
- 15x `hash = "sha256:..."`
- 19x `sha256 = "sha256:..."`

(I can post a list of files and/or commits if needed?)

**Notify maintainers**
I'm not sure who all needs to know, so I'll start by apologizing to anyone unduly spammed, and list a reason for each:
- travis-ci @domenkozar @garbas @matthewbauer @grahamc
- https://github.com/NixOS/nix/commit/6024dc1d97212130c19d3ff5ce6b1d102837eee6 @zimbatm @edolstra
- https://github.com/NixOS/nix/pull/3433 @LnL7
- regulars I recognize who committed 2+ of the hashes that matched grep: @FRidh @jonringer @emilazy @colemickens @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89275

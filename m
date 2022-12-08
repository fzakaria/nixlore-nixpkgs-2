From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: fix -mtune= validation, add ARM, add fallbacks
Date: Thu, 08 Dec 2022 03:11:53 +0000
Message-ID: <205091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205091
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Before this commit, cc-wrapper/default.nix was using `isGccArchSupported` to validate `-mtune=` values.  This has three problems:

- On x86, `-mtune=` can take [the same values as `-march`, plus two additional values](https://gcc.gnu.org/onlinedocs/gcc-12.2.0/gcc/x86-Options.html#:~:text=The%20choices%20for%20cpu-type%20are%20the%20same,extra%20choices%20for%20cpu-type) `generic` and `intel` which are not valid for   `-march`.

- On Arm64, `-mtune=` does not take the same values as `-march=`; instead [it takes the same values as `-mcpu`](https://gcc.gnu.org/onlinedocs/gcc-12.2.0/gcc/AArch64-Options.html#g_t-march-and--mcpu-Feature-Modifiers#:~:text=permissible%20values%20for%20cpu%20are%20the%20same%20as%20those%20available%20for%20-mtune
).

- On PowerPC, *all* `-march=` flags are rejected, so `isGccArchSupported` ought to unconditionally return false (see #205242), yet `-mtune` *is* allowed.

This commit fixes these three problems by adding a new `isGccTuneSupported` function.  For `isx86` this returns `true` for the two special values and otherwise defers to `isGccArchSupported`.  This commit also adds support for `-mtune=` on Arm64, PowerPC, and MIPS.

On Arm64, Clang does not accept as wide a variety of `-mtune=` values as Gcc does.  In particular, Clang does not tune for big.LITTLE mixed-model chips like the very popular RK3399 ([found in 6 of the 33 ARM boards on the NixOS wiki](https://nixos.wiki/wiki/NixOS_on_ARM)), which is `-mtune=cortex-a72.cortex-a53`.  To address this problem, this commit also adds a function `findBestTuneApproximation` which can be used to map clang-unsupported tunings like `cortex-a72.cortex-a53` to less-precise tunings like `cortex-a53`.

The work which led to this commit arose because we now have packages, like `crosvm`, which use *both* `clang` *and* `gcc`; `NIX_CFLAGS_COMPILE` can no longer be used for those packages since it doesn't distinguish between clang and gcc.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux (full workstation rebuild with `gcc.arch="bdver1"; gcc.tune="native"`)
  - [x] aarch64-linux (with `gcc.tune="cortex-a72.cortex-a53"`)
  - [x] powerpc64le-linux (full workstation rebuild with `gcc.tune="power9"`)
  - [X] mips64el-linux (cross from powerpc64le-linux, router packageset with `gcc.tune="octeon3"`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205091
base-commit: 7b0da5c46bb29f975a3fea27cfb114bda3105509

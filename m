From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] imagemagick: Allow compilation without --with-gcc-arch
Date: Tue, 01 Jun 2021 02:02:29 +0000
Message-ID: <125150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125150
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `--with-gcc-arch` flag is used to specify the value used for `--march` and `--mtune` [1], therefore it does not make sense to fail the evaluation simply because it's not enumerated by us. However, it's necessary to specify `--without-gcc-arch`, otherwise the config script will try to guess the values which leads to incompatible/non-determinstic artifacts.

I also have doubts whether some of the current values in the `if` arms are even correct. For example, `aarch64` is not a [valid value](https://gcc.gnu.org/onlinedocs/gcc/AArch64-Options.html) for `-march`/`-mtune` in aarch64 GCC. They "work" because the config script [gracefully falls back](https://nix-cache.s3.amazonaws.com/log/yvym034fgcxg6jn58r8adf9nikag33yk-imagemagick-7.0.11-13.drv) (search for "whether C compiler accepts").

Tested by compiling imagemagick7 natively on riscv64 (with #115406 and #125132 for dependencies). A dependency of imagemagick6 does not build on riscv64 but that's a separate issue. This should not affect currently "supported" targets.

[1] https://github.com/ImageMagick/ImageMagick/blob/850d5a9fc5d8d6ae7534421737a1709efe164a77/m4/ax_gcc_archflag.m4

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125150
base-commit: de7e0f7dee2deeda620e0c940362e2e63ad5f6bf

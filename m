From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 08 Jun 2020 10:24:04 +0000
Message-ID: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change
I wanted to have a try at updating binutils (I took the work of @lovesegfault #86954), and as all packages needed to be recompiled, I tried to make gcc10 default.

## Things done

- [x] Fix `ld: multiple definition of` (made gcc10 use `-fcommon` by default)
- Fix packages to work with `-fnocommon`
   - [x] gdbm
- [x] Fix python's `_findLib_ld`
- [x] Fix libomxil-bellagio build
- [x] Fix game-music-emu build (updated it)
- [x] Fix rEFInd build (TODO: build it with gcc10)
- [x] Fix dhcp build
- [x] Fix pythonPackages.cffi (TODO: make tests pass)
- [x] Fix pythonPackages.numpy (`ImportError: liblapack.so.3: ELF load command address/offset not properly aligned`)
- [x] Fix systemd

### Make clean fixes for

- [x] rEFInd
- [x] pythonPackages.cffi
- [x] blas and lapack
- [x] libopus
- [x] qt512
- [x] ncmpcpp
- [x] libreoffice
- [x] range-v3
- [x] zimg

___

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89793
base-commit: f3139e90caeeabd5953b4c97e1c04cb430e9e06f

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv: add uutils-coreutils stdenv
Date: Sun, 14 Mar 2021 02:54:41 +0000
Message-ID: <116274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To try this use the pkgsUutils overlay and replace python3 with any package:
```shell
nix-build -A pkgsUutils.python3
```
ToDo:
- [x] merge https://github.com/NixOS/nixpkgs/pull/116241
- [x] wait for https://github.com/NixOS/nixpkgs/commit/1f831f0552f92680c3868794a9ffe00e2ee7f8cb to be in master

Issues preventing us from using it in a stdenv:
- [x] autotools does not work because the died not handle escape codes https://github.com/uutils/coreutils/issues/1817
- [x] install does not work when installing files from directors https://github.com/uutils/coreutils/issues/1823
- [x] head does not work with null bytes https://github.com/uutils/coreutils/issues/1822
- [x] touch cannot parse some date https://github.com/uutils/coreutils/issues/2311
- [x] cp to many files open https://github.com/uutils/coreutils/issues/2312
- [x] cp main panic https://github.com/uutils/coreutils/issues/2314
- [x] converting absolute symlinks to relative ones https://github.com/uutils/coreutils/issues/2335
- [x] ln multiple --symbolic https://github.com/uutils/coreutils/issues/2359
- [x] missing symlink from test to `[` https://github.com/uutils/coreutils/issues/2420
- [x] tr posix character classes https://github.com/uutils/coreutils/issues/2421
- [x] cp dangling or nested symlinks https://github.com/uutils/coreutils/issues/2422
- [x] cp permission denied https://github.com/uutils/coreutils/issues/2423
- [x] cut not working in rustc https://github.com/uutils/coreutils/issues/2424
- [x] Fix installation of [ symlink https://github.com/uutils/coreutils/pull/2491
- [x] Create completion directories incase they do not exist https://github.com/uutils/coreutils/pull/2490

###### Motivation for this change
- Try it out!
- https://discourse.nixos.org/t/rust-coreutils-replacement/11867

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116274
base-commit: dec1b5ca57bcee24b66f4784642649b5107f53a8

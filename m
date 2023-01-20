From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: don't include drvs in disallowedRefs as build-time deps.
Date: Fri, 20 Jan 2023 15:12:25 +0000
Message-ID: <211783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211783
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations listed as `disallowedReferences` or `disallowedRequisites`, currently end up as build-time dependencies.
This is problematic since the disallowed derivations will be built by nix as build-time dependencies, while those derivations might take a very long time to build, or might not even build successfully on the platform used. However, in order to scan for disallowed references in the final output, knowing the out path is sufficient, and the out path can be calculated from the derivation without needing to build it, saving time and resources.

While the problem is less severe for `allowedReferences` and `allowedRequisites`, since we want the derivation to be built eventually, we would still like to get the error early and without having to wait while nix builds a derivation that might not be used (e.g. if we listed the wrong one).

Before this PR:
```
$ nix-store --query --references (nix-store --query --deriver (nix build --print-out-paths --impure --expr 'with import <nixpkgs> {}; hello.overrideAttrs(_: { disallowedReferences = [ busybox ]; })'))
/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
/nix/store/8xiy49msk7nv3k3rmqzjxsspk3ssdmx8-bash-5.2-p15.drv
/nix/store/49dccsl44fyr6dvq9rwcgfr83girbyld-hello-2.12.1.tar.gz.drv
/nix/store/kh9inglxgaqj5098maivgy9iljbxpjww-stdenv-linux.drv
/nix/store/ip726rdk102f49mfkkkks81bqixrrqli-busybox-1.35.0.drv
```
After this PR:
```
$ nix-store --query --references (nix-store --query --deriver (nix build --print-out-paths --impure --expr 'with import ./. {}; hello.overrideAttrs(_: { disallowedReferences = [ busybox ]; })'))
/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
/nix/store/vqc7gh7myk6jpj642f9w2amygvazvjs6-bash-5.2-p15.drv
/nix/store/5ygyqwm9b47jfsxwck22fva8h15d50dg-stdenv-linux.drv
/nix/store/m58pdpyr80sais1bi36kicwc2bcd0s51-hello-2.12.1.tar.gz.drv
```
Note how in the first case `busybox` ends up as a build-time dependency, and will be built or substituted if it's not yet in the nix store. In the second case, with the changes in this PR, it no longer ends up as a build-time dependency and won't be built or substituted.

There is also [an issue for nix](https://github.com/NixOS/nix/issues/4629) itself to fix this on a lower level, [where the approach implemented in this PR was suggested](https://github.com/NixOS/nix/issues/4629#issuecomment-800873798).
I don't agree with the conclusion on that issue and I think that it is a perfectly sensible use case to disallow references so that they cannot be accidentally included in the future and that we should not expect from our users to have to use `unsafeDiscardStringContext` to get the correct behaviour in that case.

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211783
base-commit: 645af55243a863c174aa78fdf329930021aebb3d

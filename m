From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] socket-vmnet: pass every makeFlags element to make install
Date: Sun, 13 Dec 2026 05:09:08 +0000
Message-ID: <601690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601690
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`installPhase` runs `make PREFIX=$out $makeFlags install.{bin,doc}`.  The package sets `__structuredAttrs = true` since its init (5cb2dbb287c5, #543157), so `$makeFlags` expands to the first element only and `SOURCE_DATE_EPOCH=0` is dropped.  `install.bin` and `install.doc` do not read it and the targets are already built, so the output does not change.

This passes `"${makeFlags[@]}"`.

`make` argv on aarch64-darwin, replayed with the evaluated array:
```
before: <make> <PREFIX=/nix/store/OUT> <VERSION=1.2.2> <install.bin> <install.doc>
after:  <make> <PREFIX=/nix/store/OUT> <VERSION=1.2.2> <SOURCE_DATE_EPOCH=0> <install.bin> <install.doc>
```
Sandbox build on a GitHub runner, Nixpkgs 478c8314389e without (before) and with (after) this commit, aarch64-darwin:
```
before: <make> <PREFIX=/nix/store/...-socket-vmnet-1.2.2> <VERSION=1.2.2> <install.bin> <install.doc>
after:  <make> <PREFIX=/nix/store/...-socket-vmnet-1.2.2> <VERSION=1.2.2> <SOURCE_DATE_EPOCH=0> <install.bin> <install.doc>
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601690
base-commit: 42119f4a80cf6c17bfbc47da81c7ca3c960ae939

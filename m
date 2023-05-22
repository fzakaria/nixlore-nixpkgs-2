From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nix: 2.13.3 -> 2.15.1
Date: Mon, 22 May 2023 15:18:04 +0000
Message-ID: <233439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233439
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates the stable Nix version from 2.13.3 to 2.15.1.

There's some information floating around that the 2.14 update is currently blocked, but nobody really explained why that would be the case:

> @SuperSandro2000: This PR blocks bumping nixVersions.stable to 2.14.
> — https://github.com/NixOS/nixpkgs/pull/146515#issuecomment-1475463482

> @Artturin: Will need https://github.com/NixOS/nixpkgs/pull/146515 before a stable bump
> — https://github.com/NixOS/nixpkgs/pull/218889#issuecomment-1451041087

> @balsoft: 2.14.0 is still broken (although now for different reasons).
> — https://github.com/NixOS/nix/pull/5588#issuecomment-1472228955

> @Ma27: Can we also backport the `nix_2_15` attribute to stable, please? The default nix version not, of course %)
> — https://github.com/NixOS/nixpkgs/pull/225800#issuecomment-1506793029

Although these issues have been popping up:
- This Nix PR by @balsoft as the potential root cause: https://github.com/NixOS/nix/pull/5588
- This Nix issue: https://github.com/NixOS/nix/issues/7937

Note that the [release branch-off will be today](https://github.com/NixOS/nixpkgs/issues/223562), so assuming that we're not merging this today this will not make it to NixOS 23.05.

Ping @Mic92 @zowoq @NixOS/nix-team

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233439
base-commit: efa3fbab05840eb42047f233a6cca05cce206fb2

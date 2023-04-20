From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] make-derivation.nix: warn that meta.available is deprecated
Date: Thu, 20 Apr 2023 21:30:21 +0000
Message-ID: <227342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227342
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Deprecate `meta.available` and recommend `lib.meta.availableOn stdenv.hostPlatform` instead.

`meta.available` is affected by impure environment variables like `NIXPKGS_ALLOW_NONSOURCE`. It's okay for environment variables like that to cause a build to fail, but if we start switching dependencies in and out based on `meta.available` we can get builds that succeed **differently** when you flip those on.

This actually happened to me shortly after I started using `allowNonSource=false`, and it was a total nightmare to debug: https://github.com/NixOS/nixpkgs/pull/179648

Despite the similar-sounding name, `lib.meta.availableOn` doesn't have this problem. It is unaffected by impure environment variables and `config.allowXYZ` preferences.  It only checks `meta.{platforms,badPlatforms}`.

https://github.com/NixOS/nixpkgs/pull/227120#discussion_r1173096638

Also adds three commits which change the (only) three uses of `meta.available` in nixpkgs to use `lib.meta.availableOn` instead.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/227342
base-commit: 234cd6bb95c870203bb13fa66ca12c67686f544b

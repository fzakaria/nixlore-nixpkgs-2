From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] playwright: init at 1.22.0
Date: Mon, 01 Aug 2022 08:48:30 +0000
Message-ID: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a follow-up on @techknowlogick's work from #171577.

The module seems to work now, although a bit more documentation is probably needed. In summary, setting this environment variable should work (choose one):
```plain
PLAYWRIGHT_BROWSERS_PATH=${python.pkgs.playwright.browsers-linux}
PLAYWRIGHT_BROWSERS_PATH=${python.pkgs.playwright.browsers-mac}
```
Note that `browsers-linux` is just a bundle containing FFMpeg and Chromium from Nixpkgs, symlinked to match the directory structure from upstream, instead of the ones provided by Playwright. Playwright's documentation more or less [advises against doing this](https://playwright.dev/python/docs/browsers), but in my (admittedly very limited) testing it seemed to work.

`browsers-mac` still contains a few experiments on using patchelf to patch the upstream browser builds, but I gave up on finding all the required libraries and decided to split the bundle by platform. That stuff can be removed before merging.

Some things (like sha256sums for all platforms) are still missing, but any thoughts are appreciated.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/184511
base-commit: 1ca4c178dd4f3520e3be42e186dce71362f53aea

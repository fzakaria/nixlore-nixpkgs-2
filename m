From: "BurNiinTRee" <BurNiinTRee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/binfmt: fix extension for *-windows entries
Date: Mon, 20 Feb 2023 13:48:29 +0000
Message-ID: <217313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217313
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per the kernel [docs ] extensions in binfmt
registry entries should not contain the leading dot.

[docs]: https://docs.kernel.org/admin-guide/binfmt-misc.html

###### Description of changes

The dot stopped windows executables from launching even when `boot.binfmt.emulatedSystems = [ "x86_64-windows" ]` is set.

@matthewbauer It seems you added these entries. Do you remember if there was a reason that Windows executables are detected using the file extension, as opposed to the [more] [widely] [documented] magic bytes (i.e. `x86_64-windows = {magicOrExtension = "MZ";}`)?

[more]: https://docs.kernel.org/admin-guide/binfmt-misc.html
[widely]: https://www.man7.org/linux/man-pages/man5/binfmt.d.5.html
[documented]: https://en.wikipedia.org/wiki/Binfmt_misc

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217313
base-commit: 70414d340baab99231000e4af02ec812e7d0c17b

From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Thu, 09 Mar 2023 03:33:02 +0000
Message-ID: <220263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I can split in further PRs if the changes are judged to warrant further evaluation. The four changes are independent, but were developed when working on flicker-free boot in my personal config. They are not intrinsically linked, but write out a story.

**Always install with bootloader id** fixes an oversight where choosing not to touch EFI variables, but not installing as removable, wouldn't install to the distro-owned path in the ESP. This is problematic if you're including additional components in your boot chain, as it means the binary for GRUB may be installed at a different location depending on an unrelated option. Registering GRUB to the EFI boot order shouldn't change where we install it.

**Fix extraFiles in subdirectories** ensures that files in subdirectories passed to `extraFiles` gets installed. With this, it's possible to add some other component to the ESP, for example `rEFInd` could be copied for problematic systems, or other fun shenanigans like using [HackBGRT](https://github.com/samueldr/HackBGRT) to change the vendor logo used during boot. This change makes it work just like it does with `systemd-boot`.

**Add support for timeoutStyle** allows configuring a GRUB option, making it possible to hide it during boot. Though it looks like `countdown` would be nice, it is not. It will always show a text-mode countdown. Boooh. `hidden` completely hides it, it can be shown with ESC, F4 or by holding shift (as documented upstream). Hidden [with other patches](https://github.com/NixOS/nixpkgs/pull/220261) allows for flicker-free boot.

Finally, **Insert required image modules for themes** ensures that any modules needed for the theme are copied over. Without this, the example config for the `theme` option (`pkgs.nixos-grub2-theme`) wouldn't work.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/220263
base-commit: d34767b6ee079afe4ce5fa8dd8d16e80dd92bb0b

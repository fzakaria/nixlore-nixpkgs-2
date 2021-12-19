From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/systemd-boot: Add installBootloaderFiles option to allow only copying kernels and creating BLS entries
Date: Sun, 19 Dec 2021 22:29:36 +0000
Message-ID: <151370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151370
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I boot NixOS using the OpenCore bootloader. This bootloader is able to
boot into linux by searching for boot loader specification entries inside
/loader/entries directories on any partition whose filesystem it has EFI
drivers available for. In this use case, the systemd-boot module actually
installing the systemd-boot bootloader files to the boot partition is
undesirable: it pollutes the ESP partition with unnecessary files and folders,
namely /loader/loader.conf, /loader/random-seed, /EFI/Linux/, /EFI/systemd-boot/
and /EFI/BOOT/, the latter of which both contain the systemd-boot EFI image.
In turn, this pollutes the OpenCore bootloader menu since it also adds an entry
for the BOOT*.efi image under /EFI/BOOT/. Additionally, most modern motherboards
use similar logic to add BIOS boot options based on the presence of such EFI
images in a /EFI/BOOT/ folders on partitions, which is also potentially unwanted.

This pull request simply adds an option (defaulting to true so there is
no functional change unless a user specifically sets this option to false),
that avoids ever installing these bootloader files. I have provided no functionality
to "clean" up the boot partition automatically when switching from true to
false, as this is best handled manually by a system administrator (these files, after
having been copied to the boot partition aren't part of or referenced by the nix store,
unless I am mistaken). Anything memtest86-related is completely unaffected by
the option, if enabled, that image will be installed and an entry will be created
for it, even if this is set to false. This change currently applies cleanly on master
and nixos-21.11 (the branch I am using).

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151370
base-commit: c9873fdef0413155137da5bbfde78b6e61d65097

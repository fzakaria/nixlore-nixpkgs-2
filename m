From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Thu, 29 Sep 2022 17:20:39 +0000
Message-ID: <193551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Init mac-fdisk & [pdisk](https://opensource.apple.com/source/pdisk/pdisk-9/pdisk.html), tools for handling the [Apple Partition Map (APM)](https://en.wikipedia.org/wiki/Apple_Partition_Map) disk partitioning format.

The original upstream for mac-fdisk seems lost to time. I think it was accessible on `ftp://ftp.mklinux.apple.com/pub/Other_Tools/` then prolly migrated / was mirrored on `ftp://ftp.mklinux.org/pub/Other_Tools/`, both of which seem dead (or at least inaccessible to me). Several other distributions are using a Debian mirror or their own mirrors / pre-modified copies. I've opted to also use the mostly-unmodified Debian mirror + a variety of patches from Adélie Linux that apply common patches, introduce wider platform support (for example x86_64), fix compilation on modern systems (missing includes, migrations to strerror). For this reason, I'm also using their CVS as that package's homepage.

`pdisk` is an Apple-maintained evolution of the original tool. It comes with a slightly different set of additions compared to mac-fdisk, does some of the same modernisations as all of the mac-fdisk patches and updates the platform support from Mac OS to OS X / macOS. Some new files are licensed under APSL-1.0, I can add an entry for it to `lib.licenses` if that would be better. I have currently marked it as free, but I'm not sure what our guidelines for this are though:
![Bildschirmfoto von 2022-09-29 19-13-30](https://user-images.githubusercontent.com/23431373/193097819-c92fb9b4-71cb-409f-a313-82b3320fc6d9.png)

Distributions seem to carry either mac-fdisk or pdisk. I haven't had to do any disk modifications with either of them so just to be safe, I've added both. I've built both cross & natively for ppc64 and they can both read my disk partitions.

![Bildschirmfoto von 2022-09-28 22-53-33](https://user-images.githubusercontent.com/23431373/193056605-8c7286c8-dbe7-49aa-a6aa-d38479ed465c.png)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
Just listing disk partitions, no modifications to them yet.
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193551
base-commit: 0faf685478b5f2a5d878ef59192c59f2eb40526e

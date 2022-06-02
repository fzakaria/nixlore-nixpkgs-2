From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/modules/system/boot/loader/raspberrypi: enable u-boot support for rpi 4
Date: Thu, 02 Jun 2022 23:43:14 +0000
Message-ID: <176018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176018
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

allows installation of u-boot to the /boot directory of a rpi4 system via
```
boot.loader.raspberryPi = {
  enable = true;
  uboot.enable = true;
  version = 4;
};
```
whereas previously `version = 4` would have triggered an assertion in the derivation.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

i've been using this for about a month on the raspberry pi 400, which uses the same SOC as the rpi4.
i haven't tested the 32-bit code path.

it's not clear to me why support was previously disabled at this level: i think it's just an artifact of history.
the nixos SD image gained support for rpi4 in cc5baf2d8671d2f2dd9e00fc8bbc96d769ec27e0 (2019/08/17).
that commit added the branch which throws "U-Boot is not yet supported on the raspberry pi 4" (which my patch removes).
nixpkgs u-boot gained rpi4 support in 95cd8c8d7be15606a0ec418dc313726ff170d9ee (2020/09/12).
i think at that point we could have enabled rpi support here but it was overlooked.

tagging @tkerber for his earlier involvement in this area.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/176018
base-commit: c5516d1d0045d0bc777dc01aa314fbe163eb2680

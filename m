From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] platformio: fix udev path
Date: Fri, 27 Jan 2023 11:02:51 +0000
Message-ID: <212941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212941
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

My system build failed because of this line:
```
services.udev.packages = [ pkgs.platformio ];
```
the error was:
```
error: builder for '/nix/store/by6bnr5qwz4hbgiiar3bx9kf9dycf8q9-udev-rules.drv' failed with exit code 1;
       last 5 log lines:
       > Adding rules for package /nix/store/2gkyfm0iknhya91g992yfdl693ss7d78-logitech-wheel-udev-rules
       > Copying /nix/store/2gkyfm0iknhya91g992yfdl693ss7d78-logitech-wheel-udev-rules/lib/udev/rules.d/99-logitech-wheel.rules to /nix/store/m745a54gv3achgwjk30y6rmfz8in7vb3-udev-rules/99-logitech-wheel.rules
       > Adding rules for package /nix/store/b42fi4zl9qa7dxqc447vmsp3fr11hc5p-platformio
       > Copying /nix/store/b42fi4zl9qa7dxqc447vmsp3fr11hc5p-platformio/lib/udev/rules.d/99-platformio-udev.rules to /nix/store/m745a54gv3achgwjk30y6rmfz8in7vb3-udev-rules/99-platformio-udev.rules
       > cat: /nix/store/b42fi4zl9qa7dxqc447vmsp3fr11hc5p-platformio/lib/udev/rules.d/99-platformio-udev.rules: No such file or directory
       For full logs, run 'nix log /nix/store/by6bnr5qwz4hbgiiar3bx9kf9dycf8q9-udev-rules.drv'.
```
this was caused by a missing symlink:
```
> ls -la /nix/store/b42fi4zl9qa7dxqc447vmsp3fr11hc5p-platformio/lib/udev/rules.d/99-platformio-udev.rules
lrwxrwxrwx 2 root root 83 Jan  1  1970 /nix/store/b42fi4zl9qa7dxqc447vmsp3fr11hc5p-platformio/lib/udev/rules.d/99-platformio-udev.rules -> /nix/store/sg3q28q6m1k4q9g436ccpn0q7kr1d468-source/scripts/99-platformio-udev.rules
> ls -la /nix/store/sg3q28q6m1k4q9g436ccpn0q7kr1d468-source/scripts/99-platformio-udev.rules
ls: cannot access '/nix/store/sg3q28q6m1k4q9g436ccpn0q7kr1d468-source/scripts/99-platformio-udev.rules': No such file or directory
```
It seems the udev file has changed location in the platformio repository:

https://github.com/platformio/platformio-core/blob/61ba8afee6117810972083a1d300c587ff728bec/platformio/assets/system/99-platformio-udev.rules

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212941
base-commit: 449bb45c17b37d388bcc5c408decb4037c3a871c

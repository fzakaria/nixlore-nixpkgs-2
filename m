From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] enable NixOS installer for powerpc64le
Date: Fri, 23 Sep 2022 22:27:22 +0000
Message-ID: <192672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It boots!  And `petitboot` (the bootloader) even recognizes the syslinux table, so `nixos-rebuild switch -p` should work.

https://user-images.githubusercontent.com/54836058/192197859-87141759-0ea5-405a-827a-eca445db8857.png https://user-images.githubusercontent.com/54836058/192200838-1b7cc740-490d-4f2d-b35b-52366cf231b7.png

Screenshots are taken from the machine running `minicom`, connected to the serial console; all of my PowerPC machines are headless at the moment.

To get the results above, download a [statically built `nix` for powerpc64le](https://hydra.nixos.org/job/nixpkgs/cross-trunk/powerpc64le-nixCrossStatic.nixStatic.x86_64-linux) and do the following:
```
nix build -f nixos -L \
  -I nixos-config=nixos/modules/installer/sd-card/sd-image-powerpc64le.nix \
  --argstr system powerpc64le-linux \
  config.system.build.sdImage

zstdcat -d result/sd-image/nixos-sd-image-*.img.zst \
  | pv -ratep \
  > /dev/${YOUR_SD_CARD}

reboot
```
I built from nixpkgs mainline at 3ad7b8a7e8c2da367d661df6c3742168c53913fa, but it should work at any commit after that.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/192672
base-commit: dc3ac9dc4275d44c70339ef9db7577ef02a25d1c

From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Tue, 29 Aug 2023 22:35:42 +0000
Message-ID: <252225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Add a `fetchDebianPatch` helper, to acquire patches from `sources.debian.org`.
- Document it, in the [fetchers] chapters of the nixpkgs manual.
- Convert `pythonPackages.pysimplesoap` to its use, as a demonstration.

[fetchers]: https://nixos.org/manual/nixpkgs/unstable/#chap-pkgs-fetchers

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Rationale

While packaging `pythonPackages.debianbts` (#252173), @mkg20001 pointed out that the
quick helper I wrote could be more widely-useful.  A cursory search confirmed as much:

`rg -c 'debian\.org.*\.patch'` found 154 matches across 74 files
pkgs/top-level/perl-packages.nix:6

pkgs/desktops/mate/mate-utils/default.nix:1

pkgs/games/rrootage/default.nix:1

pkgs/games/btanks/default.nix:4

pkgs/games/t4kcommon/default.nix:1

pkgs/games/megaglest/default.nix:1

pkgs/games/torcs/default.nix:4

pkgs/games/globulation/default.nix:4

pkgs/games/tumiki-fighters/default.nix:1

pkgs/games/lgames/lbreakout2/default.nix:1

pkgs/games/scorched3d/default.nix:1

pkgs/games/torus-trooper/default.nix:1

pkgs/applications/misc/xneur/default.nix:2

pkgs/applications/misc/slic3r/default.nix:3

pkgs/applications/radio/tlf/default.nix:1

pkgs/applications/audio/sooperlooper/default.nix:1

pkgs/applications/audio/eq10q/default.nix:1

pkgs/applications/audio/mpg321/default.nix:1

pkgs/applications/networking/freefilesync/default.nix:2

pkgs/applications/networking/modem-manager-gui/default.nix:3

pkgs/applications/networking/mailreaders/mutt/default.nix:1

pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/default.nix:1

pkgs/applications/window-managers/afterstep/default.nix:1

pkgs/applications/science/math/giac/default.nix:1

pkgs/applications/science/logic/hol_light/default.nix:1

pkgs/applications/emulators/pcsxr/default.nix:8

pkgs/os-specific/linux/tiptop/default.nix:1

pkgs/os-specific/linux/i7z/default.nix:3

pkgs/os-specific/linux/macchanger/default.nix:5

pkgs/misc/drivers/hplip/default.nix:1

pkgs/misc/drivers/foomatic-filters/default.nix:1

pkgs/tools/archivers/arj/default.nix:23

pkgs/tools/archivers/unzip/default.nix:3

pkgs/tools/archivers/sharutils/default.nix:2

pkgs/tools/security/super/default.nix:1

pkgs/tools/typesetting/tex/texlive/bin.nix:1

pkgs/tools/security/pinentry/default.nix:1

pkgs/tools/security/tpm-tools/default.nix:1

pkgs/tools/audio/pasystray/default.nix:2

pkgs/tools/system/fakeroot/default.nix:1

pkgs/tools/package-management/checkinstall/default.nix:1

pkgs/tools/compression/bsdiff/default.nix:4

pkgs/tools/backup/partimage/default.nix:1

pkgs/tools/networking/uwimap/default.nix:1

pkgs/tools/networking/nfstrace/default.nix:1

pkgs/tools/networking/wifite2/default.nix:3

pkgs/tools/text/catdoc/default.nix:1

pkgs/tools/networking/openssh/default.nix:1

pkgs/tools/networking/p2p/amule/default.nix:1

pkgs/tools/inputmethods/m17n-lib/otf.nix:3

pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix:1

pkgs/tools/filesystems/jfsutils/default.nix:1

pkgs/misc/cups/drivers/cups-drv-rastertosag-gdi/default.nix:1

pkgs/servers/mail/dovecot/default.nix:1

pkgs/development/libraries/qt-5/5.15/default.nix:5

pkgs/development/libraries/flann/default.nix:3

pkgs/development/libraries/nss/generic.nix:1

pkgs/development/libraries/intel-media-driver/default.nix:1

pkgs/development/libraries/jxrlib/default.nix:3

pkgs/development/libraries/SDL_Pango/default.nix:1

pkgs/development/libraries/libmatheval/default.nix:3

pkgs/development/libraries/libicns/default.nix:1

pkgs/development/libraries/libconfuse/default.nix:2

pkgs/development/libraries/libqtdbustest/default.nix:2

pkgs/development/libraries/bulletml/default.nix:1

pkgs/development/libraries/plib/default.nix:1

pkgs/servers/prayer/default.nix:2

pkgs/development/tools/vagrant/0004-Support-system-installed-plugins.patch:1

pkgs/development/tools/misc/intltool/default.nix:1

pkgs/development/python-modules/boto/default.nix:2

pkgs/development/python-modules/brian2/default.nix:1

pkgs/development/interpreters/spidermonkey/common.nix:1

pkgs/development/ruby-modules/gem-config/default.nix:1

pkgs/data/fonts/openmoji/default.nix:1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252225
base-commit: 743f1b8475ff86d5cdbad89642ed66ea80ff0e12

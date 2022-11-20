From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamviewer: remove qtwebkit
Date: Sun, 20 Nov 2022 09:04:29 +0000
Message-ID: <202024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202024
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

due to https://github.com/NixOS/nixpkgs/pull/201028 and the deprecation of qtwebkit teamviewer refuses to evaluate.

qtwebkit isn't needed for teamviewer and is therefore removed.

Ping @ maintainers:

@jagajaga @jraygauthier

Note: I also tried to update to the newest version 15.35.7. Teamviewer builds but for some reason doesn't start. In the logs I can find these (new) errors:
`QML load error: qrc:/ui/MessageBox/MessageBoxQt.qml:3:1: module "QtQuick.Dialogs" is not installed, Errorcode=11`
I've tried various other qt-packages, but to no avail. ~~Only adding `qtwebkit`back helped.~~

Also, [officially](https://community.teamviewer.com/English/kb/articles/6318-how-to-install-teamviewer-for-linux) teamviewer doesn'trequire Qt to be installed:
``` 
Note: As of TeamViewer 15.19 Qt is not required to be installed. Below TeamViewer 15.19 Qt 5.6 is recommended for the best experience.
```Thats only partly true. It packages its own version of Qt.

Doing a `dirdiff`  of the two packages (15.29.4 and 15.35.7)  don't yield any obvious differences concerning Qt.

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/202024
base-commit: 301bc4abff0f3188b0e297b24e4e2f5fc2968c6f

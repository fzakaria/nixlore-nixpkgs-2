From: "cas1no" <cas1no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] viber: add 'QML2_IMPORT_PATH' to the wrap
Date: Sat, 31 Jul 2021 12:16:18 +0000
Message-ID: <132213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132213
X-GitHub-Login: cas1no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The Viber app doesn't work, and reports the following error:
```
QQmlApplicationEngine failed to load component
qrc:/QML/MainWindow.qml:1:1: plugin cannot be loaded for module "QtQuick": The plugin '/nix/store/8vzr4063138lziddimgsspdn1ic0i7li-qtdeclarative-5.15.2-bin/lib/qt-5.15.2/qml/QtQuick.2/libqtquick2plugin.so' uses incompatible Qt library. (5.15.0) [release]
Segmentation fault (core dumped)
```
###### Things done
Just added the path to the qml lib, which is already presented in the Viber package.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132213
base-commit: 0ae0c8b9903fdaa94a6d165b6a4777537ed513df

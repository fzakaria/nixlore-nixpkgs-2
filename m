From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt6.qtbase: add patch: use qt.conf from NIXOS_QT_CONF
Date: Tue, 24 May 2022 19:36:38 +0000
Message-ID: <174306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174306
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow setting the path to qt.conf via environment variable NIXOS_QT_CONF

useful for wrapping and debugging

fix https://github.com/NixOS/nixpkgs/pull/174275#issuecomment-1136109814
based on https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133896656

also implement NIXOS_QT_CONF_DEBUG. example output:
```
$ cat qt.conf 
[Paths]
Prefix = /some-prefix
Data = /other/path
ArchData = /other/path/arch-data

$ ( cd /tmp && NIXOS_QT_CONF_DEBUG=1 NIXOS_QT_CONF=/home/milahu/qt-cmake-template/qt.conf /nix/store/7ypi19gfb1jwkh1yzy6j3bx0asiznnqy-helloworld-1.0.0/bin/hello-qt6 )
hello
NIXOS_QT_CONF_DEBUG: loading qt.conf from /home/milahu/qt-cmake-template/qt.conf
NIXOS_QT_CONF_DEBUG: QLibraryInfo paths:
NIXOS_QT_CONF_DEBUG: PrefixPath             = /some-prefix
NIXOS_QT_CONF_DEBUG: DocumentationPath      = /some-prefix/doc
NIXOS_QT_CONF_DEBUG: HeadersPath            = /some-prefix/include
NIXOS_QT_CONF_DEBUG: LibrariesPath          = /some-prefix/lib
NIXOS_QT_CONF_DEBUG: LibraryExecutablesPath = /some-prefix/libexec
NIXOS_QT_CONF_DEBUG: BinariesPath           = /some-prefix/bin
NIXOS_QT_CONF_DEBUG: PluginsPath            = /some-prefix/plugins
NIXOS_QT_CONF_DEBUG: QmlImportsPath         = /some-prefix/qml
NIXOS_QT_CONF_DEBUG: ArchDataPath           = /other/path/arch-data
NIXOS_QT_CONF_DEBUG: DataPath               = /other/path
NIXOS_QT_CONF_DEBUG: TranslationsPath       = /some-prefix/translations
NIXOS_QT_CONF_DEBUG: ExamplesPath           = /some-prefix/examples
NIXOS_QT_CONF_DEBUG: TestsPath              = /some-prefix/tests
NIXOS_QT_CONF_DEBUG: SettingsPath           = /some-prefix
```
cc @NickCao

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174306
base-commit: 23ec1c06c0176c4172ea57466cc1832a980f4367

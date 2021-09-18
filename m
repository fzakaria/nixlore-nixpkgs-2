From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sat, 18 Sep 2021 09:15:58 +0000
Message-ID: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`tsm-client` (a.k.a. IBM Spectrum Protect)

* update to newest version ~~8.1.12.0~~ ~~8.1.13.0~~ ~~8.1.13.1~~ ~~8.1.13.2~~ 8.1.13.3 (fix for log4j, cf. #150288)
* fix (optional) support for `lvm2` volume backup
* fix missing `gnugrep` runtime dependency
* put `makeWrapper` in `nativeBuildInputs`
* add explicit package option `enableGui`
* set `meta.mainProgram`
* add some sandboxing options for `tsm-backup` systemd service
* add automated tests

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- Tested execution of all binary files (usually in `./result/bin/`)
  - [x] Extensively tested `dsmc`: Connects to configured server and uploads files
  - [x] Superficially tested `dsmj`: Java GUI seems to work, but only tested in enviornment without configured server, so it complained about missing configuration (as expected)
  - [ ] other binaries: I don't know about their purpose
  - [x] tested new sandboxing options only within NixOS 21.05 system
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138386
base-commit: 1ea75adb020b250a8459b6cadcb66543b6c1e217

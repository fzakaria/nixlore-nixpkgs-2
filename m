From: "brandonweeks" <brandonweeks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: silence unused option warnings on 5.x kernels
Date: Sat, 19 Mar 2022 23:10:04 +0000
Message-ID: <164906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164906
X-GitHub-Login: brandonweeks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes:
```
warning: unused option: DEBUG_STACKOVERFLOW
warning: unused option: EXT4_ENCRYPTION
warning: unused option: F2FS_FS_ENCRYPTION
warning: unused option: RCU_PERF_TEST
warning: unused option: XEN_SCRUB_PAGES
warning: unused option: XEN_SELFBALLOONING
warning: unused option: XEN_STUB
warning: unused option: XEN_TMEM
```
- DEBUG_STACKOVERFLOW: [defaults to no, remnant of grsecurity support](https://github.com/NixOS/nixpkgs/commit/52cd3538ff0214f0416455322cec299d2a43a436)
- EXT4_ENCRYPTION: [removed in 5.1](https://github.com/torvalds/linux/commit/643fa9612bf1a29153eee46fd398117632f93cbe)
- F2FS_FS_ENCRYPTION: [removed in 5.1](https://github.com/torvalds/linux/commit/643fa9612bf1a29153eee46fd398117632f93cbe)
- RCU_PERF_TEST: [renamed in 5.10](https://github.com/torvalds/linux/commit/4e88ec4a9eb17527e640b063f79e5b875733eb53)
- XEN_SCRUB_PAGES: [removed in 4.19](https://github.com/torvalds/linux/commit/197ecb3802c04499d8ff4f8cb28f6efa008067db)
- XEN_SELFBALLOONING: [removed in 5.3](https://github.com/torvalds/linux/commit/814bbf49dcd0ad642e7ceb8991e57555c5472cce)
- XEN_STUB: [marked broken in 3.9](https://github.com/torvalds/linux/commit/76fc253723add627cf28c09c79fb67e71f9e4782)
- XEN_TMEM: [removed in 5.3, defaulted to module prior](https://github.com/torvalds/linux/commit/814bbf49dcd0ad642e7ceb8991e57555c5472cce)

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164906
base-commit: b9acbc4b40c35a10c91dadc30bbeb0a3743ea005

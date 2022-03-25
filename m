From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/podman: Add zfs to wrapper if enabled
Date: Fri, 25 Mar 2022 02:32:27 +0000
Message-ID: <165725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165725
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Using `oci-containers` with podman:
```
Mar 25 02:06:07 nixos systemd[1]: Starting podman-ctname.service...
Mar 25 02:06:08 nixos podman-ctname-pre-start[1402336]: Error: the 'zfs' command is not available: prerequisites for driver not satisfied (wrong filesystem?)
Mar 25 02:06:08 nixos systemd[1]: Started podman-ctname.service.
Mar 25 02:06:08 nixos podman--start[1402344]: Error: the 'zfs' command is not available: prerequisites for driver not satisfied (wrong filesystem?)
Mar 25 02:06:08 nixos systemd[1]: podman-ctname.service: Main process exited, code=exited, status=125/n/a
Mar 25 02:06:08 nixos podman-ctname-post-stop[1402353]: Error: the 'zfs' command is not available: prerequisites for driver not satisfied (wrong filesystem?)
Mar 25 02:06:08 nixos systemd[1]: podman-ctname.service: Failed with result 'exit-code'.
Mar 25 02:06:08 nixos systemd[1]: podman-ctname.service: Scheduled restart job, restart counter is at 5.
Mar 25 02:06:08 nixos systemd[1]: Stopped podman-ctname.service.
Mar 25 02:06:08 nixos systemd[1]: podman-ctname.service: Start request repeated too quickly.
Mar 25 02:06:08 nixos systemd[1]: podman-ctname.service: Failed with result 'exit-code'.
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/165725
base-commit: cee88c2a1f636a3eaf5a1a07ed8ee904b1e22116

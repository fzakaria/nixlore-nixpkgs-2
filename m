From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] virtualbox: 6.1.26 -> 6.1.28
Date: Fri, 29 Oct 2021 07:23:34 +0000
Message-ID: <143595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143595
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

This PR currently does not work. I want to document what I did so far. I am able to build virtualbox with `nix-build -E "with import . {}; virtualbox"`, but I can't successfully run ` nix-build nixos/tests/virtualbox.nix`. The error is
```
applying patch /nix/store/1q258qxlxf7g19h7bzsa4kp5dxsp361b-hardened.patch
patching file include/iprt/mangling.h
Hunk #1 succeeded at 1695 (offset 255 lines).
Hunk #2 succeeded at 1735 (offset 256 lines).
patching file include/iprt/path.h
Hunk #1 succeeded at 1222 (offset 158 lines).
patching file include/iprt/process.h
Hunk #1 succeeded at 353 (offset 26 lines).
patching file src/VBox/HostDrivers/Support/SUPR3HardenedVerify.cpp
Hunk #1 succeeded at 1531 (offset 29 lines).
patching file src/VBox/Main/src-server/generic/NetIf-generic.cpp
Hunk #1 succeeded at 48 (offset 1 line).
Hunk #2 succeeded at 95 (offset 6 lines).
Hunk #3 FAILED at 201.
1 out of 3 hunks FAILED -- saving rejects to file src/VBox/Main/src-server/generic/NetIf-generic.cpp.rej
patching file src/VBox/Runtime/r3/path.cpp
patching file src/VBox/Runtime/r3/process.cpp
Hunk #1 succeeded at 117 with fuzz 1 (offset 6 lines).
patching file src/VBox/Main/src-server/NetworkServiceRunner.cpp
patching file src/VBox/Main/src-all/MachineLaunchVMCommonWorker.cpp
```
It seems that we need to update `hardened.patch`. Ping @sander @winterdeaf @ixmatus @aszlig @NeQuissimus for helping on updating`hardened.patch`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/143595
base-commit: a79bc1f40a47a9aea13e776865caec312c1e974a

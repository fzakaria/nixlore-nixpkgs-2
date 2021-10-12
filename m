From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Tue, 12 Oct 2021 19:03:21 +0000
Message-ID: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* https://github.com/NixOS/nixpkgs/issues/105049
* https://github.com/NixOS/nixpkgs/issues/65415
* and potentially https://github.com/NixOS/nixpkgs/issues/89487

###### Things done

I added a test case to detect this. Before fix:
```
Test "systemd reads timezone database in /etc/zoneinfo" failed with error: ""
Traceback (most recent call last):
...
```
after the fix it passes.

My main worry is introducing some kind of security issue which is why I put the fix _after_ the setuid checking code.

I don't have the CPU cycles on my laptop to check all glibc dependent packages so not sure what the protocol is here..

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141398
base-commit: b073a17f6893e3c0fc8fd8fa95631ca18471c622

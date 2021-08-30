From: "AntonHakansson" <AntonHakansson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obinskit: 1.1.4 -> 1.1.8
Date: Mon, 30 Aug 2021 13:31:49 +0000
Message-ID: <136183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136183
X-GitHub-Login: AntonHakansson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to the latest release of Obinskit, namely version 1.1.8.
One caveat is that the new electron version requires that the program is run with a `--no-sandbox` flag when executed as the root user which, on my machine, is necessary for accessing `/dev/*` devices.
I have successfully tested:
- updating the keyboard firmware
- changed the key layout, lightning profiles, and edited/installed new macros

###### Motivation for this change
Most recent build of Obinskit includes features such as factory reset and other [bug fixes](https://www.hexcore.xyz/obinskit/releases).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136183
base-commit: d874a520155a73111f227744672254de0624aae5

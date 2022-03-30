From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kanidm: init at 1.1.0-alpha.7
Date: Wed, 30 Mar 2022 03:30:30 +0000
Message-ID: <166358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166358
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This packages the current alpha release of kanidm, including the work-in-progress web UI (which was the only bit of packaging that had to deviate from standard `buildRustPackage` stuff).

You can learn more about kanidm here: https://github.com/kanidm/kanidm#kanidm

This adds just the package (which includes the kanidm cli, notably, a useful tool for interacting with hosted kanidm servers).

In a future PR, I plan to also add a NixOS module for running the kanidm server.

There's additional packaging work that could be done, notably nixos `pam`, `nsswitch`, and ssh key integration options, but I also think those can be done in a future PR.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
    Yes, verified the kanidm server ran (with the upstream './examples/insecure_server.toml' config), and verified the web UI worked correctly.
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166358
base-commit: a9286c66135309916be0bd74dada4c5171e1c689

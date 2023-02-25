From: "thequux" <thequux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] powerdns, pdns-recursor: find config in /etc by default
Date: Sat, 25 Feb 2023 16:28:51 +0000
Message-ID: <218280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218280
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This makes the powerdns and pdns-recursor services find their config in /etc by default.

The prior configuration would look in the nix store for the config; this was never useful, as the configuration would need to be built with the server package to even exist. Further, this resulted in admins of systems running either service needing to run the administration tools (pdns_control or rec_control) with an explicit config path, which was itself in the nix store, under an unpredictable (from the admin's perspective) path.

With these changes, the packages look for their configuration in /etc by default, and the associated nixos modules create a symlink from /etc/powerdns (or /etc/powerdns-recursor) to the actual running configuration, which allows admins to simply use pdns_control with no flags to control the running service.

No release note was created, as I'm not sure whether this is considered a "significant" change; the complete uselessness of the prior defaults mean that there cannot have been any users who depend on that behaviour.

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218280
base-commit: 5801b4eea09c5cb646ba35c03351ff31558d37ee

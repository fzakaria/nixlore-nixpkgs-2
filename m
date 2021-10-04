From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] command-not-found: remove NIX_AUTO_INSTALL
Date: Mon, 04 Oct 2021 19:48:40 +0000
Message-ID: <140519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140519
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I think at this point it's pretty much consensus within the community that
`nix-env` is a footgun, especially for beginners. Previously we modified
`command-not-found.pl` to suggest `nix-shell` instead of `nix-env`, to avoid
newcomers from stumbling upon `nix-env` and taking that imperative escape hatch
to hell.

This PR removes the `NIX_AUTO_INSTALL` functionality from `command-not-found.pl`
altogether. This would enable users to configure `command-not-found` to
automatically install the missing binary for any command they type with
`nix-env`. I cannot see how this is desirable, and I don't think we should have
this option available. It's essentially a guaranteed way to cause havoc in your
environment.

cc. @edolstra

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140519
base-commit: 25da0b3bbbeb703285a493c0773dcccf3d46009b

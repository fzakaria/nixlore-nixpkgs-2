From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] treewide: clean up fedorahosted.org URLs
Date: Wed, 29 Sep 2021 23:24:54 +0000
Message-ID: <139977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139977
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fedorahosted.org has apparently [been dead since 2017](https://fedoraproject.org/wiki/Infrastructure/Fedorahosted-retirement). I grepped through Nixpkgs and changed the `meta.homepage` URLs to where projects are hosted now, where that was easy to figure out. Since links to tarballs hosted on fedorahosted.org are also dead, I switched those to new URLs that produce the same hashes.

numad doesn't offer tarballs and doesn't tag releases, so I picked the revision that the cached tarball on Hydra (/nix/store/7w0wnw97jh2n0v2bqsx0fivlbnbgh0m0-numad-0.5.tar.xz) was taken from.

There are some leftovers that seem like unmaintained projects with no replacement URLs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/139977
base-commit: a4d96cd808f13d924988938ecf9a46b2a2787fa3

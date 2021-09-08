From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Meillisearch: module cleanup
Date: Wed, 08 Sep 2021 07:40:48 +0000
Message-ID: <137078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137078
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

meilisearch module cleanup

- switch noAnalytics default to true since the crate is by default compiled without the analytics feature. (it gave me some problems on compilation when packaging, that is why I haven't included it in the package by default)
- add some missing environment variables. coming from https://docs.meilisearch.com/reference/features/configuration.html#options . The notable exception is the snapshot feature. I left it out since I don't have time to test it. Hopefully the next person can improve upon this.
- The one problem where I haven't found a solution is the masterKey secret. Note that by default this is not used. The default running mode is `development` which doesn't require that key. I haven't found a way around the fact that upstream wants to read the secret from an environment variable. I opened an issue asking them to enable reading it from a file, it got moved into a feature request list.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/137078
base-commit: fd67a012391bd6bb322d4393afc03d829b4cdefd

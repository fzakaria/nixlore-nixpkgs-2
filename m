From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/35] stdenv: enable failglob
Date: Mon, 25 Oct 2021 13:44:44 +0000
Message-ID: <142860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142860
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR aims to enable failglob for stdenv. This means that now a glob in bash that does not match will return a failure.
This seems to me like the "saner" default.
This should hopefully surface old globs that don't match anymore so they can be removed.
In case you want to match against something that potentially exists, the recommended way is
```
shopt -u failglob
shopt -s nullglob
```
(nullglob is actually what you want, if something doesn't match, bash will return nothing, as opposed to the default where bash returns the glob).

@vcunat the linux hydra queue is empty right now, if I can get a job, that would be amazing.

@andersk You've been very knowledgeable about shell in the past, perhaps you will spot something that I missed. (Thank you for the original recommendation of setting failglob instead of nullglob).

I've tested building `perl` on local, and didn't find any problem. No doubt the linux stdenv build might contain some more fails.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/142860
base-commit: c6f7ec4c2a6b2910f53d083fd2a8d191d72758ac

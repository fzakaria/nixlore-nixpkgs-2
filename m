From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] D compiler update
Date: Fri, 27 Aug 2021 12:36:40 +0000
Message-ID: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmd 2.095.1 -> 2.097.2
ldc 1.25.1 -> 1.27.1

###### Motivation for this change

In #127932 I wanted to make DMD support multiple versions, but that was decided against. However, the pull request was also a regular compiler update and gathered a lot miscellaneous improvements from @SuperSandro2000 . This PR is including those, but without the multi-version scheme. I left the existing version dependencies on the build script though, because @lionello mentioned he wants the user to be able to override the versions himself.

@ThomasMader mentioned he wants DMD and LDC to be based on the same frontend, so I decided to increment LDC too,

###### Things done

Test-compiled and ran a hello world with both compilers

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135905
base-commit: 8f2bdd8d77167dd170b596af6b7cb6bf2a0716e1

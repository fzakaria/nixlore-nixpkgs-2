From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: suggest adding `deleteVendor = true;`
Date: Mon, 13 Sep 2021 08:01:48 +0000
Message-ID: <137624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137624
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when the `vendor` folder exists, buildGoModule suggests adding `vendorSha256 = null;`
but with `vendorSha256 = null;` i get
```
error: tar: /nix/store/xxxxxxxxxxxxxxxxxxxxxxxxxx-source: Cannot read: Is a directory
```
fixed by adding  `deleteVendor = true;`
EDIT: not fixed. same error from tar

`src` is a `fetchFromGitHub` expression, not sure why buildGoModule expects an archive

observed while building [gitea](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/version-management/gitea/default.nix) with buildGoModule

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
GitHub: https://github.com/NixOS/nixpkgs/pull/137624
base-commit: 6d488e823899d2dc1c2ce746a900b3267e93c2f7

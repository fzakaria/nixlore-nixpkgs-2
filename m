From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtile: restore derivation name
Date: Wed, 25 Aug 2021 03:42:39 +0000
Message-ID: <135622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135622
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
closes: #135613

before:
```
$ nix-build -A qtile
this derivation will be built:
  /nix/store/ddi3var8hd6pg9zpqr6nxkg45lbg3yf3-python3-3.9.6-env.drv
building '/nix/store/ddi3var8hd6pg9zpqr6nxkg45lbg3yf3-python3-3.9.6-env.drv'...
created 279 symlinks in user environment
/nix/store/hnnrsl70vlbi9yhhxg824f1j4giz6jar-python3-3.9.6-env
```
after:
```
[21:04:57] jon@jon-desktop /home/jon/projects/nixpkgs (qtile-restore)
$ nix-build -A qtile
/nix/store/02p0a5nypkhr2pzifb0k95d027r5269c-qtile-0.18.0
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/135622
base-commit: 3963e8140af6a23c0b3b0e5373f7aa59aeca75ca

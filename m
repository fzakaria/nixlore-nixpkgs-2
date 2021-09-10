From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [staging-next] python3Packages.backports*: use pythonNamespaces
Date: Fri, 10 Sep 2021 16:07:57 +0000
Message-ID: <137294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The python3 versions of this library should be using native namespaces, fixes ceph failure:
```
building '/nix/store/yn26z3rgiqgrpj56hy40zyncvdhhyiws-python3-3.9.6-env.drv'...
error: collision between `/nix/store/r3qim50y9ikhcykgrfvqbqajni41k3cv-python3.9-backports.functools_lru_cache-1.6.4/lib/python3.9/site-packages/backports/__pycache__/__init__.cpython-39.pyc' and `/nix/store/w90icpb3iijnjnhn5p9m8qrwzd5fgl2i-python3.9-backports-entry-points-selectable-1.1.0/lib/python3.9/site-packages/backports/__pycache__/__init__.cpython-39.pyc'
builder for '/nix/store/yn26z3rgiqgrpj56hy40zyncvdhhyiws-python3-3.9.6-env.drv' failed with exit code 25
cannot build derivation '/nix/store/isda93b9p6j6jbhxfj874h2k6kv151wb-ceph-16.2.5.drv': 1 dependencies couldn't be built
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/137294
base-commit: d9341eafa20d9a214b107744e0bbeb3754216012

From: "tysonzero" <tysonzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcjs: remove duplicate vector patch
Date: Sat, 23 Oct 2021 20:58:23 +0000
Message-ID: <142689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142689
X-GitHub-Login: tysonzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`vector` cannot currently be built with `ghcjs` due to a redundant patch that duplicates changes that were already merged into the library itself.

[The patch](https://github.com/NixOS/nixpkgs/blob/d448615f5ea2b136e9497ac749b5670b71bb1da0/pkgs/development/compilers/ghcjs/patches/vector-ghcjs-storable-set.patch)

[The relevant vector-0.12.3.1 library code](https://hackage.haskell.org/package/vector-0.12.3.1/docs/src/Data.Vector.Storable.Mutable.html)

This gives the following error:

```
applying patch /nix/store/p29fa8ivn0qdd2dpxkipxq55a23gcw66-vector-ghcjs-storable-set.patch
patching file Data/Vector/Storable/Mutable.hs
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file Data/Vector/Storable/Mutable.hs.rej
builder for '/nix/store/85z4xcl6r97lf4qfc2gas199iiad3gl7-vector-0.12.3.1.drv' failed with exit code 1
cannot build derivation '/nix/store/z8rkxjfc3cfsdbz5xilgyx13yvz6igwb-aeson-1.5.6.0.drv': 1 dependencies couldn't be
```

###### Things done

The patch application and the patch itself were removed.

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [X] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142689
base-commit: 3478ac5c5ba30b841cb8096d314c01fa553b19a3

From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vaultenv: reduce closure size
Date: Tue, 26 Oct 2021 11:22:53 +0000
Message-ID: <142945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142945
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `vaultenv` package includes a `lib` directory, which depends on many Haskell packages and GHC, and this makes the closure 3 GB. This `lib` directory is not needed to run `vaultenv`, by removing it we remove the dependencies, and the closure size shrinks to 46 MB.
```
$ nix path-info --size --json --recursive $(realpath vaultenv-before) | jq 'map(.narSize) | add'
3050311792

$ nix path-info --size --json --recursive $(realpath vaultenv-after) | jq 'map(.narSize) | add'
45831568
```
~~I am not very familiar with the Haskell packaging infrastructure though; is `rm`-ing the `$out/lib` the right thing to do, or is there a better way?~~ It turns out there is a better way, this uses `justStaticExecutables` now.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142945
base-commit: 2190ff6ea6ad9d4eaf7a19cd67d9d4ccbaf1093b

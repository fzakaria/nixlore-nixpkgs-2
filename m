From: "max-privatevoid" <max-privatevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd-boot: Use os.path.realpath to fully resolve symlinks
Date: Thu, 24 Jun 2021 16:13:12 +0000
Message-ID: <128023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128023
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
os.readlink only resolves one layer of symlinks. This script explicitly relies on the real path of a file for deduplication, hence symlink resolution should recurse.

The usual symlink path for a NixOS system to its initrd is:
```
/nix/store/...-nixos-system/initrd
 -> /nix/store/...-the-actual-initrd
```
One resolution step is enough here. However, a [particular deployment tool](https://github.com/serokell/deploy-rs) produces system generations that wrap nixos-system such that the chain now goes:
```
/nix/store/...-activatable-nixos-system/initrd
 -> /nix/store/...-nixos-system/initrd
     -> /nix/store/...-the-actual-initrd
```
which requires recursive resolution.

Fixes https://github.com/serokell/deploy-rs/issues/94
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128023
base-commit: 21e25c659f62a010d057c54b3e8b04ee4f7fbfbe

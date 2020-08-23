From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.installer.btrfsSubvolDefault: fix warning
Date: Sun, 23 Aug 2020 14:10:17 +0000
Message-ID: <96094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96094
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before:
```
machine: must succeed: btrfs subvol set-default $(btrfs subvol list /mnt | grep 'nixos' | awk '{print \$2}') /mnt
machine # awk: cmd. line:1: {print \$2}                                        
machine # awk: cmd. line:1:        ^ backslash not last character on line
machine # awk: cmd. line:1: {print \$2}                                                                                                                        
machine # awk: cmd. line:1:        ^ syntax error                              
machine # [   29.449275] BTRFS info (device vda3): setting incompat feature flag for DEFAULT_SUBVOL (0x2)                                                      
```
After:
```
machine: must succeed: btrfs subvol set-default $(btrfs subvol list /mnt | grep 'nixos' | awk '{print $2}') /mnt
machine # [   12.283682] BTRFS info (device vda3): setting incompat feature flag for DEFAULT_SUBVOL (0x2)
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96094
base-commit: 40ae9e79dda88912d37d83a7a07bb5d863425c2a

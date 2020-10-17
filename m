From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: 5.8.15 -> 5.8.16
Date: Sat, 17 Oct 2020 11:06:11 +0000
Message-ID: <100816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100816
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Potentially security critical PR in the context of BleedingTooth. [5.8.16](https://cdn.kernel.org/pub/linux/kernel/v5.x/ChangeLog-5.8.16) releases a lot of bluetooth updates.

###### Things done
Ran nix-build nixos/tests/kernel-latest.nix with kernelPackages set to linuxPackages_5_8.

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)):
```
$ cd nixos/tests
$ sed -e s/linuxPackages_latest/linuxPackages_5_8/ kernel-latest.nix > foo.nix 
$ nix-build foo.nix
```
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100816
base-commit: 57adf7c2f86e4a76c39a18b7f9e9314e4f8d89a7

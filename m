From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nmap-unfree: init at 7.91
Date: Wed, 17 Feb 2021 08:50:58 +0000
Message-ID: <113381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113381
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With 7.91 `nmap` changed the license and the new home-made license which is considered "non-free" by multiple parties. In the last couple of weeks there was not much process (see https://github.com/nmap/nmap/issues/2199) in resolving the issue.

This means that `nmap-7.80`is the last release which is available under an "Open source" license. We hope that this is only for now and that `nmap-unfree` is a temporarily workaround.

The graphical part was removed as `zenmap` is still Python 2 and depends no longer maintained parts. There is an [upstream PR](https://github.com/nmap/nmap/pull/2088) pending that contains the migration to Python 3 and pygobject. The same goes for `ndiff`. It's still Python 2 and the porting is [not done](https://github.com/nmap/nmap/pull/1807). Both patches are huge and it seems that they can't be applied without modifications. Thus, `nmap-unfree` focuses on the scanner itself.

Related #105119

Related to #81418

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113381
base-commit: e0f6e514b1194dab73a627bced804805252befd1

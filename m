From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos.vnstat: homedir -> statedir
Date: Tue, 20 Apr 2021 00:32:41 +0000
Message-ID: <119914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119914
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
vnstat stopped working after a nixos rebuild (unless the chmod in `preStart` was executed)

###### Things done
remove unnecessary declaration of the daemon home directory (created by StateDirectory)
remove the now unnecessary chmod of the StateDirectory

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


i'd love to know how to write a regression test for this, my testing was:
enable module in configuration.nix
nixos rebuild
`vnstat | grep "Error"`
nixos rebuild
`vnstat | grep "Error"`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119914
base-commit: 9f3459a8abf057245de018a767e582b61d1aacdd

From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: Add fishEnvPreInit option
Date: Fri, 05 Feb 2021 01:00:39 +0000
Message-ID: <111978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111978
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This new option allows for replacing the sourcing of `/etc/fish/nixos-env-preinit.fish` with another file, optionally passing it through `fenv`. The idea here is that non-NixOS users can do something like
```nix
fish.override {
  fishEnvPreInit = sourceBash: sourceBash "${nix}/etc/profile.d/nix-daemon.sh";
}
```
and this will set up their shell environment for Nix just as though they were running NixOS.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The default build is identical before and after this change, it only affects anything if you override fish.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111978
base-commit: ead24f04b06a5d5cb224b1cb5be6ae59c58c6915

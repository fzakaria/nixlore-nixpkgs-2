From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: Add overrides to unit derivations
Date: Tue, 27 Apr 2021 19:42:33 +0000
Message-ID: <120925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120925
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This one might be a bit of a corner case but it really makes your life
easier when you need something like this. Basically, it allows adding
overrides to the derivation of unit files.

We have two use cases, both are related to out-of tree work. The first
is an out-of-tree AppArmor module that attaches profiles to the literal
unit files and loads them on activation. The second one is an override
to gitlab-runner which is needed since we run it in a really
non-standard way. It essentially removes the `!` from the ExecStartPre
line. This would not have been as easy without this module we already
had laying around. Maybe it will be of use for other people and use
cases as well.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) - `systemd.nix`
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @ajs124 since you contributed to some of this

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120925
base-commit: b2377b951598845f5769ee9acf9ac2053c2a3258

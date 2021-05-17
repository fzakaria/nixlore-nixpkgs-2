From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvd: init at 0.1.1
Date: Mon, 17 May 2021 01:26:09 +0000
Message-ID: <123310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123310
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[nvd](https://gitlab.com/khumba/nvd) is a tool I've written for inspecting installed versions of Nix packages, and for comparing built system configurations.  It can display packages that are being upgraded or downgraded between two system configs, and can be used to search the list of packages in a system's closure, in a format similar to `emerge -pv`, `apt upgrade -V`, and `apt list -i`.  It works with regular Nix builds that aren't system configs as well.  There is special handling for `environment.systemPackages` (or direct dependencies, for regular packages).

There was [interest](https://discourse.nixos.org/t/nvd-simple-nix-nixos-version-diff-tool/12397) in having it packaged in Nixpkgs, so here we go!

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `du` reports 48K for nvd itself, and 98M for its closure (all of which is Python).
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123310
base-commit: fc2e0709f03fe1d364a43ebc280ee509c3340217

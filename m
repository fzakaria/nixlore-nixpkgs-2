From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Sun, 25 Oct 2020 08:50:22 +0000
Message-ID: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Feedparser 6.0.1 was released on Sept 15. The 6.x branch is not compatible with Python 2.x anymore.

I found two packages in nixpkgs that do not work with 6.x at this point, with no upstream fix for either of them. To minimize breakage, I've kept feedparser 5.2.1 (current version) in nixpkgs as `pythonPackages.feedparser5`. I don't feel strongly about this (anything that doesn't have a plan to support Py3k in 2020 is probably not actively maintained anyway...), let me know if you'd rather me remove the relevant commits and break the reverse dependencies.

I've also fixed the derivation to add a checkPhase.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101635
base-commit: cc254086523b5337dd57a850928860e650ea8e3a

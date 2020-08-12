From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/mysql: run postStart as an unprivileged user
Date: Wed, 12 Aug 2020 02:08:03 +0000
Message-ID: <95231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95231
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- general module cleanup
- remove the need to run any part of this module as `root`
- keep consistent with `upstream`
- keep consistent with NixOS best practices

My intention is to squash e3c210dfd19f60587a98c055266570d0f950edec (`nixos/mysql: run ExecStartPost as an unprivileged user`) and a0539fbe8635205ce3e5d0bf4daba316a92651ba (`nixos/mysql: move ExecStartPost into postStart`) before merge.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

ping @thorstenweber83

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95231
base-commit: efc739f1d28dc50a14f383a71426b4467fa77dce

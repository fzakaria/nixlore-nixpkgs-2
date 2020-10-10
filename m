From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.google_cloud_dataproc: Fix package by adding missing dependencies
Date: Sat, 10 Oct 2020 09:44:37 +0000
Message-ID: <100138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100138
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF: #97479

The package was broken because two of its dependencies were missing. They were not yet packaged, so I added both.

* [`libcst`](https://github.com/Instagram/LibCST)
* [`proto-plus`](https://github.com/googleapis/proto-plus-python)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The ZHF issue says

> Please ping @NixOS/nixos-release-managers on the PR.

But it is unclear to me if that is about this PR, or about the backporting one, so I’ll ping you here.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100138
base-commit: 8ce95de3f216a906473e3d4dfff7fe5efbe8fa7f

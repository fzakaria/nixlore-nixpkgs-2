From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pythonPackages.matrix-nio: 0.15.2 -> 0.18.0, update build system and dependencies
Date: Thu, 06 May 2021 17:58:35 +0000
Message-ID: <121942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121942
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I added an upstream patch for matrix-nio so that it can A) be used for dendrite (generally) and B) can be used for nixos tests for dendrite (and synapse) since the python matrix SDK is not actively maintained.

I'm happy to split this PR out into multiple PRs, but the changes are all linked together.

###### Things done
1. add python-socks, a new depdency of aiohttp-socks
2. update aiohttp-socks
3. update unpaddedbase64, update build system to poetry
3. update matrix-nio, update build system to poetry

cc:
matrix-weechat maintainers @tilpner @emily

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [] macOS
   -  [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121942
base-commit: a014b77adeb2dad67d72be0e22f1dfe9686e82c4

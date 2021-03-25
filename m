From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python39Packages.ldap: unbreak
Date: Thu, 25 Mar 2021 20:24:11 +0000
Message-ID: <117614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117614
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This package recently started failing on hydra. I'm not entirely sure why, but I think it's connected to the upgrade of pytest from 6.1 to 6.2. https://hydra.nixos.org/job/nixpkgs/trunk/python39Packages.ldap.x86_64-linux

I looked at the way that upstream runs their tests, and they do not use pytest. They use this line: https://github.com/python-ldap/python-ldap/blob/master/tox.ini#L16-L17.

Bringing that into the nixpkgs build expression fixed the build for python39.
```
python3.9-python-ldap> Ran 292 tests in 27.414s
python3.9-python-ldap> OK (skipped=53, expected failures=3)
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117614
base-commit: a3dda724d3b1aff56baec1521641e29a07c5a926

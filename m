From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: drop protobuf override
Date: Sat, 12 Sep 2020 23:11:29 +0000
Message-ID: <97870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97870
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The aioesphome library was updated in d49fc3600efc56bd557bc3ea5ff867330dabae5f and that requires a newer protobuf version. So let's drop the override in home-assistant.
```
Requirement already satisfied: zeroconf<1.0,>=0.28.0 in /nix/store/5m4yrsfh12pfz07p2c4jdx7j27bv5j0z-python3.8-zeroconf-0.28.2/lib/python3.8/site-packages (from aioesphomeapi==2.6.3) (0.28.2)
ERROR: Could not find a version that satisfies the requirement protobuf<4.0,>=3.12.2 (from aioesphomeapi==2.6.3) (from versions: none)
ERROR: No matching distribution found for protobuf<4.0,>=3.12.2 (from aioesphomeapi==2.6.3)
```
**Untested**

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97870
base-commit: d352574eebcaa0a32ba2a7914fefefb816f68300

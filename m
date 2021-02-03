From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: list outdated libs in parse-requirements.py
Date: Wed, 03 Feb 2021 14:02:21 +0000
Message-ID: <111760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

More closely watch for outdated dependencies  used in the home-assistant ecosystem.

Before #111661 it would print this at the end of `./parse-requirements.py` run:
```
Outdated packages:
 - bt_proximity 0.0.20180217 < 0.2
 - brother 0.1.18 < 0.1.20
 - plexapi 4.1.2 < 4.2.0
 - plexauth 0.0.5 < 0.0.6
 - py-cpuinfo 5.0.0 < 7.0.0
 - fixerio 0.1.1 < 1.0.0a0
 - linode-api 4.1.8b1 < 4.1.9b1
 - libsoundtouch 0.4.0 < 0.8
 - python-telegram-bot 13.0 < 13.1
 - holidays 0.10.3 < 0.10.4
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111760
base-commit: ab5a9d5746c910ceb9b60193bf135510c3f32010

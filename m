From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mycli: 1.20.1 -> 1.21.1
Date: Wed, 01 Jul 2020 10:38:00 +0000
Message-ID: <91927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91927
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest release (https://github.com/dbcli/mycli/blob/master/changelog.md#1211).

Currently the `setup.py` restricts `prompt_toolkit to < 3.0`. Upstream has adjusted the supported version range to `>=3.0.0,<4.0.0` a few days after the 1.21.1 release.

I did try the tool with the current prompt_toolkit version in nixpkgs and noticed no obvious problems. The `postPatch` should be removed with the next upstream release.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/6xxp4vd31cpsvhkjij7n3knc52xfihd8-mycli-1.20.1	  172056576
/nix/store/nndmxssy3xljzxhfl8cjvqrlc2p4hrcs-mycli-1.21.1	  172307888
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91927
base-commit: 2c33e5da9eb9feb82e2b77000e8488fdb8032fbc

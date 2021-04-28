From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] darwin: Backport tbd stdenv (Big Sur support) to 20.09
Date: Wed, 28 Apr 2021 14:57:35 +0000
Message-ID: <121040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121040
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/118103

This backport cherrypicks the commits from these three pull requests, in order:

* https://github.com/NixOS/nixpkgs/pull/93912
* https://github.com/NixOS/nixpkgs/pull/98541
* https://github.com/NixOS/nixpkgs/pull/107013

###### Motivation for this change

Currently Big Sur is only supported on `master`, but not in any of the stable releases (e.g. 20.09), so this backports Big Sur support to 20.09 so people don't have to switch to the `nixpkgs-unstable` release in order to support Mac.

###### Things done

```bash
$ nix build --file ./default.nix hello  # On Big Sur, which succeeded
```

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121040
base-commit: 17b101e29dfff7ae02cdd00e8cde243d2a56472d

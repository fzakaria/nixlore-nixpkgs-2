From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.ansible: split into ansible and ansible-base, update to 2.10.x
Date: Sat, 10 Oct 2020 14:04:10 +0000
Message-ID: <100147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a mess.

In v2.10 the ansible package was split into collections (`ansible`) and engine (`ansible-base`).

The `ansible` package requires `ansible-base`.
The `ansible-base` package holds the executables.

This means I cannot introduce `ansible` (the collections) as a `propagatedBuildInput` into `ansible-base` (the engine), because it would create an inifinite loop. Installing the `ansible` package, instead of `ansible-base` would prevent the executables from the `ansible-base` package from landing in the PATH.

The ansible packagers clearly assume a global python path, where these things *just work*. Looking for good ideas on how to continue.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/100147
base-commit: b60f560e5189975b2b94416cafd33bf3e6787f94

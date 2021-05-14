From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonnet: 2.4.0 -> 2.5.2
Date: Fri, 14 May 2021 02:48:20 +0000
Message-ID: <122943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122943
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 -  No longer broken.
 -  Updated mono dependency to mono5.
 -  Fix / improve packaging.

###### Motivation for this change

https://github.com/NixOS/nixpkgs/pull/122759#pullrequestreview-659043536

Noticed package was marked broken as that it was using really old mono.

Also as part of:

https://github.com/NixOS/nixpkgs/issues/122042

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

 -  Upstream package tests now passing.
 -  Tested basic usage from ipython via `nix-shell -I nixpkgs=. -p 'python3.withPackages (pp: with pp; [pythonnet ipython])'`. Seems to work fine, can use dotnet types from python.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122943
base-commit: 594fbfe27905f2fd98d9431038814e497b4fcad1

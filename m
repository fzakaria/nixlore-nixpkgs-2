From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] framac: 21.1 -> 22.0
Date: Fri, 20 Nov 2020 18:33:46 +0000
Message-ID: <104403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104403
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Notes

I am not 100% sure why, but if `apron` package is kept as is, frama-c will fail at startup with this:
```
[kernel] User Error: [findlib] package 'apron.octMPQ' not found (required by `frama-c-eva')
```
However, when changed to `apron.dev`, it starts fine and works.

###### Motivation for this change

New release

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104403
base-commit: 8b010d890466ec0dc6a255b7e1e2f562d6f881bc

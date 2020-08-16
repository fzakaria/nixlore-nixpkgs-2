From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: add toApp
Date: Sun, 16 Aug 2020 19:08:43 +0000
Message-ID: <95615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95615
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce the same logic as in `nix run`, but accessible as a nix
function.

###### Motivations for this change

1. Since `nix run` will have that logic, I think it's good to also try using it inside of nixpkgs. It will force us to improve `pname` attributes so that they map to the default binary. And also expose weaknesses in the heuristic.

2. There are a lot of times in nixpkgs where we have these patterns:
```nix
'''
  ${pkgs.bash}/bin/bash bla bla bla
'''
```
which can now be replaced with:
```nix
'''
  ${lib.toApp pkgs.bash} bla bla bla
'''
```
Not all of these can be replaced but there are ~5k of those in nixpkgs using this heuristic: `$ rg '}/bin/' | wc -l`

There was a previous attempt with some discussion a long time ago, which this replaces: #67392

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95615
base-commit: 11af562a96f22dde27d20dc23604bde43964dd2b

From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: fix help for builtins
Date: Mon, 26 Apr 2021 16:14:57 +0000
Message-ID: <120756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120756
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed trailing spaces in `sed` script that made it miss an occurrence of `nroff`.

###### Motivation for this change

Due to builtin function `__fish_print_help` not being able to find command `nroff` nor `mandoc` to render help output, `-h`/`--help` option for any fish builtin command was failing with error:
> fish: Cannot format help; no parser found

This was already patched by replacing all references to `nroff` in this function by the absolute path to `nroff` executable provided by `groff` derivation.

However this patch was not functional because of trailing spaces in `sed` script that made it miss an occurrence of `nroff`, which this PR removes.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/120756
base-commit: d01c15e4d4c00f3feabea0e9ea944d2d36429d36

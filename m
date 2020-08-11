From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fpp: bugfix
Date: Tue, 11 Aug 2020 21:58:58 +0000
Message-ID: <95218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95218
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Current derivation causes error:
```
/nix/store/n994z5x2j7w03gdbm7p6q6bzph7pifad-fpp-0.9.2/bin/fpp: line 35: python3: command not found
```
when invoking fpp, reason is that the bin/fpp looks like this:
```
PYTHONCMD="python3"
```
While the derivation thinks it looks like this:
```
PYTHONCMD="python"
```
So we need to change the replace expression to replace it properly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95218
base-commit: d27f04e59ac5c7a52d1ce03681b62559ec054807

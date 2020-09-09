From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scripts/build: ensure drv eval didn't error
Date: Wed, 09 Sep 2020 17:29:48 +0000
Message-ID: <97571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97571
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
If the package will throw an error, the current script doesn't inspect the derivation value, so it will later try to build something that error'd.

Added enough logic to inspect the value from the tryEval to prevent this

Example:
```
[10:26:57] jon@nixos-laptop ~/projects/nixpkgs (master)
$ nix-build maintainers/scripts/build.nix --argstr maintainer jonringer
unpacking 'https://github.com/nix-community/NUR/archive/master.tar.gz'...
error: azure-core-1.8.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```
with changes:
```
[10:29:08] jon@nixos ~/projects/nixpkgs (fix-maintainer-script)
$ nix-build maintainers/scripts/build.nix --argstr maintainer jonringer
[10:29:15] jon@nixos ~/projects/nixpkgs (fix-maintainer-script)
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97571
base-commit: 4a3e33a9be49a58b40f42f2039cdbf2b7ee4bfe5

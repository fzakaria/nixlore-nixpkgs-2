From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] emacsPackages.magit-delta: add git as a build-time dependency
Date: Sat, 03 Oct 2020 15:29:23 +0000
Message-ID: <99485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99485
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`emacsPackages.magit-delta` fails to build:
```
Searching for program: No such file or directory, git
builder for '/nix/store/p49kg7xj0wxw2psfh1ks33qww2dzcmcs-emacs-magit-delta-20200518.2205.drv' failed with exit code 255
error: build of '/nix/store/p49kg7xj0wxw2psfh1ks33qww2dzcmcs-emacs-magit-delta-20200518.2205.drv' failed
```
Like many other magit-related packages it wants to find `git` in `PATH` at build time.

###### Things done

Added `buildWith` and `buildWithGit` functions to remove some repetitive code that adds build dependencies to Emacs packages. These are in a separate commit.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99485
base-commit: 44864cd2efcce00eea1ee36f7265ab0b7d74f8a2

From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchgit: use git-lfs from buildPackages
Date: Wed, 03 Mar 2021 16:13:28 +0000
Message-ID: <114992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114992
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When cross-compiling a package using `fetchgit` with `fetchLFS = true;`, git is built for the target host (presumably as a dependency of git-lfs, since the git used by `fetchgit` is already from `buildPackages`).

This is very similar to #51119 so I used the same approach here. With this patch the build host's version of git (and git-lfs) is used to fetch the source.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/114992
base-commit: 5c99d24d1ecc148bb9cb3bea8beb5f9e1ee4388b

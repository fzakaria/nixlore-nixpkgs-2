From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] GitLab 13.0.14 -> 13.6.0
Date: Tue, 29 Sep 2020 20:52:03 +0000
Message-ID: <99116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99116
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade GitLab to latest version

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Besides the version changes for GitLab and its dependencies, the other changes included are:
- GitLab package:
  - update patch files for changes to GitLab code:
    - [gitlab/remove-hardcoded-locations.patch](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-55b1972d258e2de5928511e45c3ddba7)
    - [gitlab/gitaly/fix-executable-check.patch](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-dfffdf744fb57ef418c3f37d6da17f61)
    - [gitlab/gitlab-shell/remove-hardcoded-locations.patch](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-1d9e427ec27348a3f8cd52043ec8819c)
  - remove duplicate Go dependencies from vendor directories before build:
    - [gitlab/gitaly/default.nix](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-a7780142640d1079f5033c815094551cL47-R47)
    - [gitlab/gitlab-shell/default.nix](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-4cb81df288767c7a74685cbd0303c4e9R21)
  - add dependency for openssl gem
    - [gitlab/default.nix](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-0c101fc5429e2575d64c90df35442981)
  - add missing new line at end of data.json file:
    - [gitlab/update.py](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-e8f8af88c7b2537de05e9e8bbcd945ccR120)
- NixOS module:
  - [update gitaly.toml configuration file](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-a8187202c46aeec728e5b8818fdce3c8R46-R52)
  - [set path for new required Kubernetes Agent Server secret](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-a8187202c46aeec728e5b8818fdce3c8R121)
    - randomly generated if non-existent
    - overwritable for actual use (either manually or with something like NixOps deployment keys)
  - [enable btree_gist extension for PostgreSQL](https://github.com/NixOS/nixpkgs/pull/99116/files#diff-a8187202c46aeec728e5b8818fdce3c8R658)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99116
base-commit: 79ce317395df96fcfe4b665a4780c0299134c698

From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarn2nix: Support custom fetch functions in mkYarnModules
Date: Mon, 04 Oct 2021 19:06:25 +0000
Message-ID: <140510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140510
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See #139227. Currently, `mkYarnPackage` and `mkYarnWorkspace` don't support some options from `.npmrc`, like fetching packages from private repositories using an authentication token header. This change allows callers of these functions to pass overrides of `fetchurl` or `fetchgit` to the `yarn.nix` expression, which allows an array of customizations. In the case of fetching from private package repositories, I may do this:
```nix
mkYarnPackage {
  # ...
  yarnNixOverrides = {
    fetchurl = args: pkgs.fetchurl ({ netrcPhase = ''cp ${./.netrc} $PWD/''; } // args);
  };
}
```
Along with a `.netrc` file like this:
```
machine npm.fontawesome.com
  login token
  password XXXXX
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140510
base-commit: 0699530f08290f34c532beedd66046825d9756fa

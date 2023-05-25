From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Thu, 25 May 2023 01:27:52 +0000
Message-ID: <233904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As always, each major version bump comes with a long list of deprecations/breaking changes.

The NixOS GitLab maintainers have spotted the following breaking changes so far:
- [PostgreSQL 12 is deprecated](https://docs.gitlab.com/ee/update/deprecations.html#postgresql-12-deprecated)
- [Use of third party container registries is deprecated](https://docs.gitlab.com/ee/update/deprecations.html#use-of-third-party-container-registries-is-deprecated) (in our case `pkgs.docker-distribution`)
- [Configuring Redis config file paths using environment variables is deprecated](https://docs.gitlab.com/ee/update/deprecations.html#configuring-redis-config-file-paths-using-environment-variables-is-deprecated)
- [Ruby dependencies have been removed in gitaly](https://gitlab.com/groups/gitlab-org/-/epics/2862)
- Various parts of gitlab now need `getconf` in their path, because the `prometheus-client-mmap` gem shells out to that.

###### Description of changes
- [x] Assert PostgreSQL >=13.6
- [x] Mention new PostgreSQL requirement in the release notes
- [x] Review and merge #233266
- [x] Update the gitlab module to use the gitlab-container-registry instead
- [x] Update redis configuration
- [x] Remove ruby dependencies in gitaly
- [x] Fix missing getconf

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233904
base-commit: ae74238d4d65b1d01881e8407237a0a3d82d3441

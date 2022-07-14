From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] dotnet-sdk: 6.0.301 -> 6.0.400, refactor to streamline dotnet updates
Date: Thu, 14 Jul 2022 20:42:15 +0000
Message-ID: <181512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181512
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Small bugfix update. See [dotnet release notes](https://github.com/dotnet/core/blob/main/release-notes/6.0/6.0.7/6.0.7.md)

This PR also includes changes to streamline future dotnet-sdk updates. Some NuGet packages are referenced implicitly by the SDK, and are dependant on the version of the dotnet sdk that currently builds.

Since these internal nuget packages were picked up by `nuget-to-nix` and added to the `deps.nix` file of packages that use `dotnet`, every update of dotnet sdk packages required a regenereration of every `deps.nix` file in `nixpkgs` that included those internal packages.

This change moves these nuget packages to be defined with the dotnet package,
and updated alongside the package version. `buildDotnetModule` has been updated to included these package in every build it does, along with the dependencies
defined in `deps.nix`.

The result is that updating of the dotnet packages is now a lot easier, requiring just running the `print-hashes.sh` script - dependant derivations no longer break.

I also included changes to `nuget-to-nix` to allow specifying a package exclusion list, and updated `fetch-deps` script to exclude those internal nuget package from the generated `deps.nix`. I didn't update any `deps.nix` in this PR to keep it small, I assume alongside with package updates these references will dissapear. It's not a problem for build or anything, dotnet finds the correct
package version among the duplicates.

This PR focuses on the .NET 6.0, other package versions are left as-is, and don't
define the internal packages. Build still works, since they are referenced in each `deps.nix`. I'm going to update other dotnet versions after this PR.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181512
base-commit: 4bd9ff729994f66894d696143357e4292f0ad8d9

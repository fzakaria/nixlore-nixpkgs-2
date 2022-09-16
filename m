From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] github-runner: use buildDotnetModule, add update script
Date: Fri, 16 Sep 2022 18:50:22 +0000
Message-ID: <191541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191541
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
This switches `github-runner` to the standard builder for dotnet, `buildDotnetModule`. Note that most phases are still the same as before, this package overwrites almost all of them. That's needed because this project only seems to be buildable with the `msbuild` style commands, which the generic builder does not support.

That being said, there are some benefits to this change; 

* `dotnetConfigurePhase` works out of the box, so this doesn't need to be ran manually.
* The fetching of dependencies is automated with `buildDotnetModule`s `fetch-deps` passthru attribute, this reliably generates a script that can create a lockfile for us.
* The code surrounding the nuget source creation was entirely standardized and removed from this derivation, which makes it both a lot nicer to read and maintain. 
* SDK-dependant Nuget packages are coupled with the SDK itself now, and are not referenced in the lockfile anymore. This prevents us from having to regenerate said lockfile upon every SDK update. 


Additional things done:

* Added an update script, figured I might as well while if I'm touching this already.
* Added the `ContinuousIntegrationBuild` and `Deterministic` flags to `msbuild` invocations to ensure our builds stay deterministic. 
* Added `meta.changelog` and `meta.sourceProvenance`.


cc @veehaitch @newAM @kfollesdal

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and “core” functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191541
base-commit: b207142dcc285f985ae6419df914262debeef12a

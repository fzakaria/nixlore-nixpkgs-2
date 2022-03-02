From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Wed, 02 Mar 2022 23:13:22 +0000
Message-ID: <162548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows users to set `nugetSha256` to resolve nuget dependencies, instead of having to manually generate a lockfile and checking it into source control. A huge improvement for the user experience! It should also make automated updating of `buildDotnetModule` derivations a lot simpler, which is great :)

This wasn't done before as dotnet allows you to specify floating version ranges for Nuget dependencies, which we obviously cannot deterministically fetch. We now generate an dotnet lockfile with `dotnet restore`, and parse it to check the version ranges it requests. If we detect any floating versions, we error out as follows:
```
depotdownloader-nuget-lockfile> Executing dotnetValidateLockfileHook
depotdownloader-nuget-lockfile> Parsing lockfile
depotdownloader-nuget-lockfile> Attempted to fetch floating NuGet dependency version(s):
depotdownloader-nuget-lockfile>   Package "Newtonsoft.Json" requested unstable version range "[13.*, )"
depotdownloader-nuget-lockfile> This project uses unstable version range(s) for it's Nuget dependencies, which we cannot deterministically fetch.
depotdownloader-nuget-lockfile> Please set the "nugetDeps" attribute to a lockfile generated with the "passthru.fetch-deps" script to ensure all dependencies are locked.
```
If not, we generate a lockfile with `nuget-to-nix` just like we do with `nugetDeps`.

We automatically attempt this when neither `nugetDeps` nor `nugetSha256` are set, just like for example `fetchurl` does when `sha256` isn't set.

I have a few ideas on how we can improve the restore process using this, but since the diff is getting pretty big already I thought it'd be best to keep that for another pr.

cc @winterqt @prusnak @SuperSandro2000 @jonringer @Mic92 hope you all don't mind the pings, would love some reviews :blush:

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
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162548
base-commit: 0ec9304a200ef7672ed58761610418ff89e6680b

From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecating old `buildDotnetPackage`- related .NET infrastructure
Date: Mon, 29 May 2023 10:58:45 +0000
Message-ID: <234775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234775
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have two ways of building .NET packages in nixpkgs: `buildDotnetModule` - the newer way, easier-to-use and better aligned with how dotnet works, and `buildDotnetPackage` - older, more complicated way that's made more for older, non-.NET Core packages.

Since the number of packages using `buildDotnetPackage` is minimal, and its existence in nixpkgs mostly introduces confustion when users stumble into the old `buildDotnetPackage` functions, which are unsuitable for modern .NET apps, I propose we work towards removing `buildDotnetPackage` and all its related functions and packages from nixpkgs.

Below I'll list a plan to make such a removal as easy as possible

## Step 1: Removing and migrating packages that use `buildDotnetPackage`

This was mostly done in https://github.com/NixOS/nixpkgs/issues/146257, with only a few standouts remaining:

- [x] `pkgs/shells/pash/default.nix` - `pash` is deprecated predecessor to PowerShell Core, since we have PowerShell Core in nixpkgs, we can safely remove it - https://github.com/NixOS/nixpkgs/pull/255380
- [x] `pkgs/applications/misc/keepass/default.nix` - https://github.com/NixOS/nixpkgs/pull/267741

## Step 2: Getting rid of `dotnet-packages.nix`

From what I can gather, `dotnet-packages.nix` was an attempt to package Nuget dependencies so they can be used in `buildDotnetPackage` packages. This is pretty unmaintanable, and is pretty much completely replaced by the dependency generation logic in `buildDotnetModule`. Still, several packages (even those that dont use `buildDotnetPackage`) use some of them. We need to rewrite them to use `mkNugetSource` (part of `buildDotnetModule`) instead.

- [x] `pkgs/games/openra/common.nix` - an update is made in #220888, but we still want to keep the old derivations. Dependencies removed in https://github.com/NixOS/nixpkgs/pull/239235
- [x] `pkgs/applications/audio/midisheetmusic/default.nix` - https://github.com/NixOS/nixpkgs/pull/257489
- [x] `boogie` is built with `buildDotnetModule` yet its a part of `dotnet-packages.nix`, it should be moved to `all-packages.nix` - https://github.com/NixOS/nixpkgs/pull/255378
- [x] `Nuget` is still used in `msbuild`, and is still supported by the Mono project. It should be migrated to a simple `mkDerivation` and moved to its own package - https://github.com/NixOS/nixpkgs/pull/255386
- [x] `pkgs/development/tools/build-managers/msbuild/default.nix` - also fixed in https://github.com/NixOS/nixpkgs/pull/255386
- [ ] After the above are done: we can safely remove the entire `pkgs/top-level/dotnet-packages.nix`

## Step 3: Getting rid of (or refactoring) packages that use `dotnetbuildhelpers`

- [ ] `pkgs/development/compilers/fsharp` - is archived upstream and now part of the dotnet CLI.
- [x] `pkgs/development/python-modules/pythonnet/default.nix` - https://github.com/NixOS/nixpkgs/pull/238601
- [x] `pkgs/development/tools/azure-functions-core-tools/default.nix` - https://github.com/NixOS/nixpkgs/pull/255367

## Step 4: Getting rid of `buildDotnetPackage` and all related functions

- [x] Remove `pkgs/build-support/dotnetenv` - https://github.com/NixOS/nixpkgs/pull/424329
- [ ] Remove `pkgs/build-support/fetchnuget`
- [ ] Remove `pkgs/build-support/dotnetbuildhelpers`
- [ ] Remove `pkgs/build-support/build-dotnet-package`
- [x] Remove references to `buildDotnetPackage` in the [NixOS wiki](https://nixos.wiki/wiki/DotNET)

And done :tada: 

## Related

Closing this issue will allow us to close issues related to `buildDotnetPackage` or caused by a confusion on how to build .NET packages.

- https://github.com/NixOS/nixpkgs/issues/162387
- https://github.com/NixOS/nixpkgs/issues/127855
- https://github.com/NixOS/nixpkgs/issues/124067
- https://github.com/NixOS/nixpkgs/issues/234374

@NixOS/dotnet

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234775

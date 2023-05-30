From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] .NET Global Tools
Date: Tue, 30 May 2023 17:55:29 +0000
Message-ID: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

A potential solution for https://github.com/NixOS/nixpkgs/issues/216285 - more info there.

This packages `fsautocomplete`, `pbm` and `fable`, superseding those older PRs:
- https://github.com/NixOS/nixpkgs/pull/206407
- https://github.com/NixOS/nixpkgs/pull/221436
- https://github.com/NixOS/nixpkgs/pull/221437

Most .NET tools shouldn't need anything other than `buildDotnetModule` to build, so I updated it in documentation.
For example, `fsautocomplete` was built from source instead of nuget.

During packaging, I encountered some problems with Paket, which should now be fixed up.

`pbm` is unfree, so it has to be packaged from nuget, and `fable` is complex to build. For them and other similar packages, I intruduced the `buildDotnetGlobalTool` helper, to make packing from nuget easier. I would prefer to encourage building from source, but due to packages like `pbm`, such a helper is needed, and I guess is better than duplicating code.

I added a new option to `buildDotnetModule`, `useDotnetFromEnv`, which modifies the application wrapper to use the .NET runtime installed in the user's environment, if available. This is the same behavior as in the `omnisharp-roslyn` package. It matches how .NET tools behave on other Linux systems.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235041
base-commit: 2c9ecd1f0400076a4d6b2193ad468ff0a7e7fdc5

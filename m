From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] netcoredbg: 2.0.0-895 -> 2.2.0-961
Date: Thu, 23 Feb 2023 09:21:06 +0000
Message-ID: <217815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217815
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

See [my update request](https://github.com/NixOS/nixpkgs/issues/217720).

This description is edited, removed my brainstorming and added a list of things done/changed:
- does not work out-of-the-box on aarch64-* due to https://github.com/dotnet/runtime/issues/78286 but the included patch (arm64.patch) fixes those compilation issues correctly
- coreclr is now in dotnet/runtime repo (using 7.x branch as per netcoredbg recommendation)
- netcoredbg now depends (during runtime) on DbgShim which was moved to a separate repo (dotnet/diagnostic). We need to pass `-p:UseDbgShimDependency=true` in order to include it in a list of deps.
- needed to enable selfContainedBuild for the managed part since it seems like it's the easiest way to force dotnet to copy relevant binaries to the out folder as well (like libdbgshim.so retrieved via the abovementioned nuget dependency)
- still, the program did not work at this stage (on linux only). Running `ldd` showed that libdbgshim cannot find `libstdc++.so.6`
- `runtimeDeps` of buildDotnetModule cannot help here, as it wraps dotnet executables, but our executable is build via cMake so it's not available for that patching.
- I've settled on using `autoPatchelfHook` to add `stdenv.cc.cc.lib` to binaries, which seems to work

Btw. Since I've already figured out a bunch of things about this package and I'm bound to dotnet via my current job and to netcoredbg via using NeoVim for dev - is there a way to become a co-maintainer on this package? I'd happily help to keep it up-to-date and working.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217815
base-commit: 86239f7faf408846391219040e67bd84db1f794a

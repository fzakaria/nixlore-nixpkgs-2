From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rebar3WithPlugins: update patches
Date: Tue, 18 Oct 2022 16:18:31 +0000
Message-ID: <196619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196619
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
Fix build error for `rebar3WithPlugins`:
```
$ nix-build . -A pkgs.rebar3WithPlugins
these 2 derivations will be built:
  /nix/store/j1a0b5g384fjdb4zaq9m0pxaxidjw7zr-rebar3-3.20.0.drv
  /nix/store/m3pxv76h2y13dp22v5prnjzyxmjm9vyg-rebar3-with-plugins-3.20.0.drv
building '/nix/store/j1a0b5g384fjdb4zaq9m0pxaxidjw7zr-rebar3-3.20.0.drv'...
unpacking sources
unpacking source archive /nix/store/7c646w7nmjjws0z2vw8qwiddlv40am1y-source
source root is source
patching sources
applying patch /nix/store/p38nkw4csb55d5bv10603iwmzzr9mlxp-skip-plugins.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/rebar_plugins.erl b/src/rebar_plugins.erl
|index f2d22233..c61fa553 100644
|--- a/src/rebar_plugins.erl
|+++ b/src/rebar_plugins.erl
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
2 out of 2 hunks ignored
error: builder for '/nix/store/j1a0b5g384fjdb4zaq9m0pxaxidjw7zr-rebar3-3.20.0.drv' failed with exit code 1;
       last 10 log lines:
       > --------------------------
       > |diff --git a/src/rebar_plugins.erl b/src/rebar_plugins.erl
       > |index f2d22233..c61fa553 100644
       > |--- a/src/rebar_plugins.erl
       > |+++ b/src/rebar_plugins.erl
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 2 out of 2 hunks ignored
       For full logs, run 'nix log /nix/store/j1a0b5g384fjdb4zaq9m0pxaxidjw7zr-rebar3-3.20.0.drv'.
```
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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/196619
base-commit: 33a0a67cbf4cf00c6ee940b83a832daa0a92e0a4

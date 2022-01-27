From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opentelemetry-collector: 0.40.0 -> 0.43.1, opentelemetry-collector-contrib: init at 0.43.0
Date: Thu, 27 Jan 2022 13:28:37 +0000
Message-ID: <157001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157001
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- opentelemetry-collector: 0.40.0 -> 0.43.1
- opentelemetry-collector-contrib: init at 0.43.0

###### Motivation for this change

* separately package `opentelemetry-collector` and `opentelemetry-collector-contrib`
* update each to their lates releases: `0.43.1` and `0.43.0` respectively
* dropped vendor proxy since it seems to build fine
* added ldflags for a smaller build (trims 3MB off the contrib build)
* dropped `CGO_ENABLED = 0;` since it builds fine without
  * we can add this back in if it's important these packages are statically linked or people can build it themselves adding `CGO_ENABLED = 0;` via an overlay
* added myself as a maintainer

the core build is 7 times smaller than the contrib build

otelcontribcol:
```bash
λ ls -al ./result/bin/otelcontribcol
.r-xr-xr-x root root 118 MB Thu Jan  1 01:00:01 1970  ./result/bin/otelcontribcol

λ du -h ./result/bin/otelcontribcol
119M	./result/bin/otelcontribcol

# the Makefile builds with the vX.X.X prefix
λ ./result/bin/otelcontribcol -v
otelcontribcol version v0.43.0
```
otelcorecol:
```bash
λ ls -al ./result/bin/otelcorecol
.r-xr-xr-x root root 17 MB Thu Jan  1 01:00:01 1970  ./result/bin/otelcorecol

λ du -h ./result/bin/otelcorecol
17M	./result/bin/otelcorecol

# the cmd/otelcorecol/main.go file does not have a vX.X.X prefix
λ ./result/bin/otelcorecol -v
otelcorecol version 0.43.1
```
I've added release notes to cover the breaking change and added a script incase people try to call `otelcontribcol` using the the non contrib package:
```bash
λ ./result/bin/otelcontribcol
ERROR: otelcontribcol is now in `pkgs.opentelemetry-collector-contrib`, call the collector with `otelcorecol` or move to `pkgs.opentelemetry-collector-contrib`
```
cc: @uri-canva what are your thoughts

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [X] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/157001
base-commit: 99deb1c41814a9991756bae8793b074544743898

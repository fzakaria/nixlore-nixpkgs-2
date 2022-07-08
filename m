From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 08 Jul 2022 15:14:56 +0000
Message-ID: <180732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a big update to the Sonic Pi package incorporating all of the changes I've made for dev versions in my personal overlay over the last year and my work with upstream as part of the core team to make Linux packaging a bit better (though that is still very much a work-in-progress)

Now that v4.0.0's been released, I'm pushing the Nix package I've been using from my personal overlay for v4.0.0 development and all of the dependencies I've had to package as well

Some notes about the changes:

* greatly reduced closure size
  - no more erlang references or dev dependencies
* ~~uses vendored aubio (for now)~~
  - ~~I plan on making an upstream PR to devendor that dependency and will post a PR here to `fetchpatch` it once I've done that~~
  - the aubio patch has been made ~~and is waiting on another upstream PR before the aubio PR will be opened~~
* no more `sonic-pi-server` command
  - this is incompatible with new daemon booter in v4 (sorry @kraem! I'm currently developing a new tool to run Sonic Pi headless that I'll release and package soon)
* desktop file included now
* optional support for imgui interface and tau widget
  - both are more for development purposes at the moment and can be removed from this PR if necessary
* slightly better follows standard build phases
  - unfortunately the Ruby vendored dependecies and qt docs generation need to be built in `preConfigure` since they're one monolithic script and are required before doing `cmake`
  - there is now a check phase which runs the same checks as Sonic Pi's CI
  - the check phase uses GNU parallel to run a temporary JACK server which obviously feels a bit sketchy but I'm not sure how best to ensure it only runs a limited-lifetime JACK server for the test
* added new dependencies
  - there is an existing `libcrossguid` package that needs to be on an old version for Kodi and Sonic Pi needs the new version hence the different name `crossguid`

cc: @c0deaddict @Sohalt @kraem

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

###### nixpkgs-review

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- crossguid
- gl3w
- kissfftFloat
- platform-folders
- sonic-pi

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180732
base-commit: b2c1806cfee2f19050aaf6ce9b6752b1a22e1097

From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minimal-bootstrap.live-bootstrap: add helper for fetching useful files
Date: Sat, 27 May 2023 17:33:11 +0000
Message-ID: <234468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234468
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The live-bootstrap project has a handful of files that make building this
software easier during the bootstrapping process. Generally these will be
Makefiles or patches.

This change adds a script to populate hashes in sources.nix and some
helper nix to make it easy to reference the files we want to fetch.

The fetcher script can fetch hashes in parallel and will skip already
fetched hashes unless told to fetch all so finishes almost instantly.

This method can be used at least until we can fetch a full live-bootstrap
bundle. Fetching the live-bootstrap tar.gz and unpacking it early in the
bootstrapping process is difficult due to 1. symlinks (not too much of an issue)
and 2. the very long filenames due to `<project name>-<full sha>` being the parent dir.

I've tried a couple different options but this felt like the best UX.
An alternative would be vendoring the files from live-bootstrap.
Fetching these individual files by hand is pretty painful though so either way
I think this is an improvement.

---
```text
λ ./pkgs/os-specific/linux/minimal-bootstrap/live-bootstrap/fetch-sources.py -h
usage: fetch-sources.py [-h] [-r | --regen | --no-regen] [-o | --overwrite | --no-overwrite] [-i [INPUT]]

options:
  -h, --help            show this help message and exit
  -r, --regen, --no-regen
                        Regenerate all hashes
  -o, --overwrite, --no-overwrite
                        Overwrite sources.nix relative to the script
  -i [INPUT], --input [INPUT]
                        Input sources.nix
```
---

I'm open to reformatting the python or squashing some of the code together so it's less verbose.
I don't write much python but I thought this would be better recieved than nodejs

Since `live-bootstrap` isn't a package itself but a set of helpers this might need some redesign.
Maybe going into utils or something?...

cc: @emilytrau @Ericson2314

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [X] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234468
base-commit: c4ad72090511903010a6c85df0c170878d6cc630

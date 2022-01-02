From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 02 Jan 2022 23:13:09 +0000
Message-ID: <153275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The gdk-pixbuf library can search for "modules" or "loaders" to extend its ability to load image formats. The modules available on a system are gathered and listed in a `loaders.cache` file, which gdk-pixbuf looks for in `$GDK_PIXBUF_MODULE_FILE`.

Gdk-pixbuf recognizes only one loaders.cache file. This isn't a problem on other distributions, which call `gdk-pixbuf-query-loaders` after installation to update the systemwide loaders.cache that contains every installed loader.

But nix can't do that, so 1) a program can't be packaged with loaders from multiple packages, and 2) if a program is packaged with a loader, the user can't extend it with other loaders in their environment.

We see the first issue with pretty much all GTK apps, which need loaders from librsvg as well as gdk-pixbuf. Our [solution](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/librsvg/default.nix#L115) is to manually merge all of gdk-pixbuf's loaders.cache entries in to librsvg's, and use only the latter. But that doesn't support any other package providing loaders.

###### Things done
A better way could be for gdk-pixbuf to accept multiple loaders.cache. (see https://github.com/NixOS/nixpkgs/pull/42562#pullrequestreview-131597125 )

First, module loading code in gdk-pixbuf is patched to read multiple paths from `$GDK_PIXBUF_MODULE_FILE`, separated by a colon.

Second, `wrapGappsHook`, which sets `$GDK_PIXBUF_MODULE_FILE` for most executables using gdk-pixbuf, is patched so that it appends to it rather than replaces it. This will let user-set loaders in `services.xserver.gdk-pixbuf.modulePackages` be recognized.

Third, the setup hook by which `gdk-pixbuf` includes its own loaders is updated to take advantage of this feature. (see https://github.com/NixOS/nixpkgs/pull/102189#issuecomment-719919574 )

Currently, packages include the hybrid-librsvg-gdk-pixbuf-loaders.cache either by setting `$GDK_PIXBUF_MODULE_FILE` for `wrapGappsHook` to pick up, or by manually supplying it to `makeWrapper`.
Even though it's possible to supply librsvg and gdk-pixbuf separately, I've left librsvg as is for compatibility's sake.
And while this patches the `wrapGappsHook` packages to append rather than replace the environment variable, the manually-wrapped packages are unchanged.

Warning: this triggers a lot of compilation.

Documentation hasn't been updated.

Tagging @jtojnar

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
- [ ] TODO Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] TODO (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/153275
base-commit: 7d4b9caf2f68d2a88fcb7045c762ae16575fc7c3

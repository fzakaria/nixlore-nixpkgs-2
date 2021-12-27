From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webp-pixbuf-loader: init at 0.0.3
Date: Mon, 27 Dec 2021 03:57:05 +0000
Message-ID: <152312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152312
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packaging https://github.com/aruiz/webp-pixbuf-loader , which allows programs using gdk-pixbuf to load webp images.

At this time this package isn't much use. The only programs making use of gdk-pixbuf are GTK apps, and `wrapGAppsHook` puts them in a wrapper that overrides the `$GDK_PIXBUF_MODULE_FILE` environment variable. See https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-486647822

Still, it works with `eog` and `ristretto`:
- configure this package in your configuration.nix
`services.xserver.gdk-pixbuf.modulePackages = [pkgs.webp-pixbuf-loader];`
alternatively, you can find this package in `nur.repos.cwyc.webp-pixbuf-loader`
- copy the wrapper script to your working directory and remove the line setting `$GDK_PIXBUF_MODULE_FILE`
`cat $(which eog) | sed -e "s/export GDK_PIXBUF_MODULE_FILE=.*//" > ./wrapper.sh`
- get a sample file if you have none
`curl https://www.gstatic.com/webp/gallery/1.webp -o sample.webp`
- launch it
`./wrapper.sh sample.webp`
(If your terminal program also launches through the GTK wrapper, then `$GDK_PIXBUF_MODULE_FILE` might have already been overwritten. In that case you'd have to find what it would have been using `nixos-option environment.variables`, and set it manually before running.)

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/152312
base-commit: 0dd481b2ad61effd97d7215046d564953a33e526

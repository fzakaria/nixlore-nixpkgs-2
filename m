From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sageWithDoc: fix documentation index
Date: Sun, 04 Sep 2022 22:38:34 +0000
Message-ID: <189776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189776
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Since basically forever, Sage docbuilding on Nix generates harmless errors of the following form:
```
Extension error (matplotlib.sphinxext.plot_directive):
Handler <function _copy_css_file at 0x7fd51e53c8b0> for event 'build-finished' threw an exception (exception: [Errno 13] Permission denied: '<dir>/share/doc/sage/html/en/reference/valuations/_static/plot_directive.css')
```
This happens because the matplotlib Sphinx extension copies a CSS file from the Nix store to `reference/SUBDIR/_static` using Python's `shutil.copy`, resulting in a read-only file. Because Sage docbuilding symlinks `reference/SUBDIR/_static` to `reference/_static`, the copying effectively happens multiple times, and therefore we get a "Permission denied" error for all but one of the 78 `reference/` subdirectories.

Sage builds docs in two passes for parallelism: Subdirectories are built separately, and then a second pass stitches them together by looking at some state files (`environment.pickle` in particular) created by Sphinx in each of the documentation subdirectories. Sphinx deletes these state files if the build fails, but functions registered as "build-finished" callbacks are an interesting gray area: What happens if they fail? Well, before Sphinx 5 this was ignored, but [Sphinx 5 considers this to be a build failure](https://github.com/sphinx-doc/sphinx/issues/10110) and deletes the relevant state files. Without them, Sage docbuilding can't create the documentation index.

This PR works around the issue by patching Sage's docbuilding to change plot_directive.css's permissions. I have submitted matplotlib/matplotlib#23805 to fix this properly, but since it will probably take a while to reach a release and the bug is almost Sage+Nix-specific, I'd rather get the workaround in Nixpkgs first (it fixes a user-reported problem).

Fixes #189607 (cc @aikrahguzar)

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189776
base-commit: 9ac9449a0a50d8daf07b08f46a5b49bc28b045ca

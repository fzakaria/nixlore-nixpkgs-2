From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] nixos/manual: optionally render configuration.nix.5 directly from MD
Date: Fri, 03 Feb 2023 01:48:49 +0000
Message-ID: <214292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214292
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

since we have an actual rendering tool now, and the other nixos manpages are written in mdoc, we can tackle configuration.nix. instead of the mdoc format we'll use the older mandoc, which is much better supported by groff: equivalent mdoc files for configuration.nix take almost an order of magnitude longer to render on groff than mandoc does. the BSD mandoc *program* doesn't much care and renders either in under a second, but since groff is likely our most used manpage viewer we really should optimize for groff rather than mandoc.

rendering configuration.nix.5 directly from options.json skips the docbook rendering step, the manpages-combined joining step with validation, and the docbook rendering step. together this amounts to about 75% less time needed to render the manpage (and ultimately the same improvement can be expected for the html manual).

rendered output of the manpage is also improved somewhat, for example we've extended the first option a little locally as a demo (not included in the PR, obviously). before:
![image](https://user-images.githubusercontent.com/82953136/216491652-004daabe-7d10-4796-b6d0-b02be5894305.png)

after:
![image](https://user-images.githubusercontent.com/82953136/216491664-7c0cda99-ff4c-4eef-88c3-e2104888fb01.png)

docbook not only doesn't look as nice (subjectively), it also drops link targets on the regular and even misrenders some things.

since this will only happen if `documentation.nixos.options.allowDocBook = false` is set it won't be active in most configurations for now, so it's a very unintrusive change. we certainly intend to use it though.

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214292
base-commit: f30a2734341993614edf1419829c03e2f63e3f4b

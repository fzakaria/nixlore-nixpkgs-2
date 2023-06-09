From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] firefox: support unsigned extensions in wrapper
Date: Fri, 09 Jun 2023 22:05:29 +0000
Message-ID: <236933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236933
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Currently draft** as I work out some quirks in the interaction between FF Policies, autoDisableScopes, and signing exclusion paths, but the overall approach is unlikely to change *too* much (hopefully).

###### Description of changes

A similar technique is done by [Arch][1], [Debian][2], [Fedora][3],
[Gentoo][4], and probably others.

Since we are only using the `app` scope, not the `system` one, don’t use
it to minimize the expansion of allowed unsigned extension paths.

`autoDisableScopes` defaults to 15 upstream, and SCOPE_APPLICATION=4, so
15 xor 4 = 11. This allows the extensions we bundle in the wrapper to be
auto-installed.

Since we can now have unsigned addons in `nixExtensions` with Firefox
release builds, remove various assertions around scenarios where they
would previously not work.

Discovering the required path by code-diving was…less than successful as
there is a lot of indirection in the handling in FF source. Instead, the
browser toolbox was used to inspect the value of
`lazy.XPIInternal.XPIStates.locations()`.

[1]: https://gitlab.archlinux.org/archlinux/packaging/packages/firefox/-/blob/29ab50162f4a89d281b9f0a0fb9e2ebce496e4ac/PKGBUILD#L120
[2]: https://salsa.debian.org/mozilla-team/firefox/-/blob/90a0107053660c575fa432615830dedf8c9b7e13/debian/browser.mozconfig.in#L30
[3]: https://src.fedoraproject.org/rpms/firefox/blob/e9c16e2628afd9e0d7f0962228bec7b0f56172d4/f/firefox-mozconfig#_16
[4]: https://gitweb.gentoo.org/repo/gentoo.git/tree/www-client/firefox/firefox-114.0.ebuild?id=0faf645c97c0d979fb10cb92e0d7e5980ffb1ea6#n815

###### Things done

I have tested, with fresh profile and *only* the regular `pkgs.firefox`:

- unsigned extension built from source
- signed extensions downloaded from addons.mozilla.org
- removing extensions from `nixExtensions` removes them
- **not** tested is transitioning from existing profile with `nixExtensions` set before this change

Note all testing was done with `pgoEnabled = false` to reduce build times.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236933
base-commit: e3f7ddd4554c6b1a1d9b72a6c74e15d5027f8a91

From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Fri, 01 Sep 2023 12:06:52 +0000
Message-ID: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

__Note:__ this is based on #243242 so that I don't have to rebase again when 254 is out, hence this is a draft, it's still reviewable though ;-)

------

`systemctl edit foobar.service` attempts to write into
`/etc/systemd/system`. This is impossible on purpose, for such a
configuration change the `configuration.nix(8)` should be modified.

However, sometimes it's still a handy feature, for instance when
debugging a broken service. For such a purpose,
`systemctl edit --runtime` is still working on NixOS and an even better
solution because it only overrides the unit temporarily by placing the
override config into `/run` rather than `/etc`.

Unfortunately, this flag isn't well-known in my experience. So inspired
by PEP668[1], RaitoBezarius nerd-sniped me into implementing a similar
warning:

    $ ./result/bin/systemctl edit libvirtd.service
    The unit-directory '/etc/systemd/system' is read-only on NixOS, so it's not possible to edit system-units directly. Use 'systemctl edit --runtime' instead.

This only applies to system-level units. Overrides for user-units are
written into `$XDG_CONFIG_HOME/systemd/user` which is not managed by
NixOS (even when using home-manager it's possible to write into that
directory).

[1] https://peps.python.org/pep-0668/

## Things done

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/252766
base-commit: d8be5d0c710412b5187815b52c2ddcc6661466ea

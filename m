From: "atopuzov" <atopuzov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nextcloud: Fix broken config file
Date: Sat, 28 May 2022 18:20:04 +0000
Message-ID: <175165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175165
X-GitHub-Login: atopuzov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
In following commit https://github.com/NixOS/nixpkgs/commit/9931c4a4072215569a80a8e31316ab35bc65c8a5 last line does not end with `,` and therefore if object store config is used it generates a broken config file.

Tested locally.
```
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: An unhandled exception has been thrown:
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: ParseError: syntax error, unexpected single-quoted string "objectstore", expecting "]" in /nix/store/3q
lk3c730dsf9gbp690h0nhxfy43jka1-nextcloud-config.php:39
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: Stack trace:
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #0 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/lib/private/Config.php(71): OC\Config->
readData()
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #1 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/lib/base.php(151): OC\Config->__constru
ct('/var/lib/nextcl...')
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #2 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/lib/base.php(583): OC::initPaths()
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #3 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/lib/base.php(1104): OC::init()
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #4 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/console.php(48): require_once('/nix/sto
re/jh50...')
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #5 /nix/store/jh50d9rx2p4b3qq752h0cxf2mp1ddvpd-nextcloud-24.0.1/occ(11): require_once('/nix/store/jh50.
..')
May 28 18:20:52 fravps01 nextcloud-setup-start[11518]: #6 {main}
May 28 18:20:52 fravps01 systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
May 28 18:20:52 fravps01 systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
```
###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/175165
base-commit: 6380e494b002b3e4eb881ad21ef087effae3e72b

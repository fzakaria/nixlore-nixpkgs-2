From: "flyx" <flyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Fri, 06 May 2022 23:14:39 +0000
Message-ID: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This adds the Python library `seafobj` and the Python WSGI application `seafdav`, both of which belong with the [Seafile](https://manual.seafile.com/extension/webdav/) server. Version is `8.0.8` which is not the most recent one, but conforms to the current versions of existing `seafile-server` and `seahub` packages.

`seafdav` provides a WebDAV interface to a running `seafile-server`. `seafobj` is a dependency of `seafdav`.

The `nixos/seafile` service has been extended to provide options for automatically starting the WebDAV extension alongside the server. I opted to not allow freeform settings since the existing settings are already confusing – some are consumed by `seafdav` itself, some by the script `server_cli` (which my setup doesn't use), and some only when using Seafile's own management script `seafile.sh` (which isn't viable for NixOS). I wanted to clearly communicate which values are actually relevant.

I reviewed the relevant code (mainly [server_cli.py](https://github.com/haiwen/seafdav/blob/master/wsgidav/server/server_cli.py)) to learn how the settings are used, and then added and used a simpler WSGI application setup script for the service setup. This enables a service setup very similar to the one of `seahub`, which also is a WSGI application. This should be easier to maintain than running the `server_cli.py` script provided from upstream.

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

ping @schmittlauch @greizgh (maintainers of the other Seafile packages)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171878
base-commit: 56c932c50ec529155ca33ea986cc64967a4c8f56

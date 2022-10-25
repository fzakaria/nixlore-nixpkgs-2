From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 09:21:52 +0000
Message-ID: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-appservice-irc/releases/tag/0.36.0

###### Description of changes

Still looking into an issue
```
matrix-appservice-irc-pre-start[892]: node:internal/modules/cjs/loader:988
matrix-appservice-irc-pre-start[892]:   throw err;
matrix-appservice-irc-pre-start[892]:   ^
matrix-appservice-irc-pre-start[892]: Error: Cannot find module './lib/logging'
matrix-appservice-irc-pre-start[892]: Require stack:
matrix-appservice-irc-pre-start[892]: - /nix/store/3yb118szbrwv8c4203mwyplnb3lh8nxh-matrix-appservice-irc-0.36.0/lib/node_modules/matrix-appservice-irc/app.js
matrix-appservice-irc-pre-start[892]:     at Module._resolveFilename (node:internal/modules/cjs/loader:985:15)
matrix-appservice-irc-pre-start[892]:     at Module._load (node:internal/modules/cjs/loader:833:27)
matrix-appservice-irc-pre-start[892]:     at Module.require (node:internal/modules/cjs/loader:1051:19)
matrix-appservice-irc-pre-start[892]:     at require (node:internal/modules/cjs/helpers:103:18)
matrix-appservice-irc-pre-start[892]:     at Object.<anonymous> (/nix/store/3yb118szbrwv8c4203mwyplnb3lh8nxh-matrix-appservice-irc-0.36.0/lib/node_modules/matrix-appservice-irc/app.js:3:13)
matrix-appservice-irc-pre-start[892]:     at Module._compile (node:internal/modules/cjs/loader:1149:14)
matrix-appservice-irc-pre-start[892]:     at Module._extensions..js (node:internal/modules/cjs/loader:1203:10)
matrix-appservice-irc-pre-start[892]:     at Module.load (node:internal/modules/cjs/loader:1027:32)
matrix-appservice-irc-pre-start[892]:     at Module._load (node:internal/modules/cjs/loader:868:12)
matrix-appservice-irc-pre-start[892]:     at Function.executeUserEntryPoint [as runMain] (node:internal/modules/run_main:81:12) {
matrix-appservice-irc-pre-start[892]:   code: 'MODULE_NOT_FOUND',
matrix-appservice-irc-pre-start[892]:   requireStack: [
matrix-appservice-irc-pre-start[892]:     '/nix/store/3yb118szbrwv8c4203mwyplnb3lh8nxh-matrix-appservice-irc-0.36.0/lib/node_modules/matrix-appservice-irc/app.js'
matrix-appservice-irc-pre-start[892]:   ]
matrix-appservice-irc-pre-start[892]: }
matrix-appservice-irc-pre-start[892]: Node.js v18.10.0
systemd[1]: matrix-appservice-irc.service: Control process exited, code=exited, status=1/FAILURE
systemd[1]: matrix-appservice-irc.service: Failed with result 'exit-code'.
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197699
base-commit: f994293d1eb8812f032e8919e10a594567cf6ef7

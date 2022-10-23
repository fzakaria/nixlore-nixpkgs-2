From: "tournemire" <tournemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] WIP: lldap
Date: Sun, 23 Oct 2022 12:05:50 +0000
Message-ID: <197362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197362
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

lldap is a lightweight LDAP server : https://github.com/nitnelave/lldap.

It includes a wasm-based web interface, which this PR fails to build at the moment (see "remaining work" below). In [an earlier ttempt](https://github.com/NixOS/nixpkgs/issues/142275#issuecomment-950436445), @aanderse used a workaround provided by @alyssais, but we can't use it as is in nixpkgs.

The goal of this WIP PR is to: 1) have a reference PR for lldap packaging, and 2) find a proper way to build the web interface. 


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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### remaining work
```
[INFO]: Checking for the Wasm target...
Error: wasm32-unknown-unknown target not found in sysroot: "/nix/store/kj59rn7lsqg97y6zpmxv6d9acs2jqjra-rustc-1.64.0"

Used rustc from the following path: "/nix/store/kj59rn7lsqg97y6zpmxv6d9acs2jqjra-rustc-1.64.0/bin/rustc"
It looks like Rustup is not being used. For non-Rustup setups, the wasm32-unknown-unknown target needs to be installed manually. See https://rustwasm.github.io/wasm-pack/book/prerequisites/non-rustup-setups.html on how to do this.


./main.js → ./pkg/bundle.js...
[!] Error: Could not resolve './pkg/lldap_app.js' from main.js
Error: Could not resolve './pkg/lldap_app.js' from main.js
    at error (/nix/store/ln0snppfk8clk121dq0minc21pz504xl-rollup-2.79.1/lib/node_modules/rollup/dist/shared/rollup.js:198:30)
    at ModuleLoader.handleResolveId (/nix/store/ln0snppfk8clk121dq0minc21pz504xl-rollup-2.79.1/lib/node_modules/rollup/dist/shared/rollup.js:22287:24)
    at /nix/store/ln0snppfk8clk121dq0minc21pz504xl-rollup-2.79.1/lib/node_modules/rollup/dist/shared/rollup.js:22250:26

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197362
base-commit: 7bc0c0e8a6530dca28c088e348766e366c575d49

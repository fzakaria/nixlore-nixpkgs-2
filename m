From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Wed, 15 Feb 2023 21:53:36 +0000
Message-ID: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Frequent failure case when fiddling with firewall rules is that the ruleset has invalid syntax and can not be loaded.
Usually this would result in the firewall failing to load at run-time, which means the host is unprotected and possibly forwarding arbitrary packets.
In the worst case it goes unnoticed.

This makes an effort to catch syntax errors in the nftables ruleset by loading them once in advance and failing the entire build when this fails.

Because nftables is fully implemented in the kernel, the LKL hijack library is used to run this in the build sandbox environment and without any special privilges.

Example output:
```
error: builder for '/nix/store/47mms8ylfhmc2jk40msgahmgxqffb7jf-nftables-rules.drv' failed with exit code 1;
       last 3 log lines:
       > ruleset.conf:6:5-16: Error: meta nfproto is only useful in the inet family
       >     meta nfproto ipv6 tcp flags syn tcp option maxseg size 1305-65535 tcp option maxseg size set 1304
       >     ^^^^^^^^^^^^
       For full logs, run 'nix log /nix/store/47mms8ylfhmc2jk40msgahmgxqffb7jf-nftables-rules.drv'.
error: 1 dependencies of derivation '/nix/store/hj42f7cr3fvhxnxal8hh74hkr0xay1h0-unit-nftables.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/640k9r9wwjimwihplhjha07c7y05p2wm-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vglbvcai4winwnp1k1wmw8fziar8ibsp-etc.drv' failed to build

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
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216531
base-commit: ed06af1114ed78c557243c6f336ed05f3281b6bd

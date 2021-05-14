From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] influxdb2: 2.0.2 -> 2.0.6 [ZHF]
Date: Fri, 14 May 2021 10:39:41 +0000
Message-ID: <122973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122973
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The build of influxdb2 was failing while building libflux because of some Rust changes:
```
commit 6f73a8570ca0cb6d567e8eaebc59293f12bb7483
Author: Arthur Gautier <baloo@superbaloo.net>
Date:   Thu Mar 25 18:03:40 2021 +0000

    rust: 1.50.0 -> 1.51.0
```
```
error: panic message is not a string literal
  --> src/core/ast/flatbuffers/tests.rs:89:28
   |
89 |             assert!(false, e);
   |                            ^
   |
note: the lint level is defined here
  --> src/core/lib.rs:1:38
   |
1  | #![cfg_attr(feature = "strict", deny(warnings, missing_docs))]
   |                                      ^^^^^^^^
= note: `#[deny(non_fmt_panic)]` implied by `#[deny(warnings)]`
= note: this is no longer accepted in Rust 2021
help: add a "{}" format string to Display the message
   |
89 |             assert!(false, "{}", e);
   |                            ^^^^^
```
Upstream fixed this in libflux with commit https://github.com/influxdata/flux/commit/3a89cfc6980d31cf5d9b5a998c2d7a1f2eb1920b

ZHF: #122042

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122973
base-commit: 18b051fde589b77fabff5cbb984aa3a5769bf357

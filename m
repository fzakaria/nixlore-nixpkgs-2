From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cinnamon.cjs: various clean up
Date: Sun, 18 Sep 2022 15:46:56 +0000
Message-ID: <191811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191811
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Remove unused args.
- Remove `makeWrapper` since it is not used (we don't do `wrapProgram` here).
- Remove checkInputs since we don't run tests (we will need `doCheck = true`).
- Clean up propagated bindings since grepping them returns nothing (should not affect `cinnamon.cinnamon-common`).
- Don't pull in `gtk4` since it is only used in an optional test.

Alternatively, we copy paste all the patches and workarounds from gjs and enable the tests (yeah it works, I am happy to do this instead if this is preferred). cjs and gjs are ~~mostly~~ the same and you can compare them with https://github.com/bobby285271/gjs/compare/1.70.0..cjs/master

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191811
base-commit: 4f9f63fb8841d92887c2a2539744b10f8f300fe5

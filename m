From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bambu: init at 2024.03
Date: Mon, 17 Jul 2023 21:48:04 +0000
Message-ID: <244062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

PandA bambu is an academic [high-level synthesis](https://en.wikipedia.org/wiki/High-level_synthesis) tool. It can be used to generate Verilog or VHDL from descriptions written in C++ or C. Bambu is the most capable free HLS tool. [github repo](https://github.com/ferrandi/PandA-bambu),  [website](https://panda.deib.polimi.it/)

Bambu can use either clang or GCC as a front end for processing C++/C input. It achieves this by including GCC and clang plugins. The compiler versions for which plugins are build have to be decided during configuration. The configuration script finds the tools for each compiler versions by their path relative to the main compiler executable (i.e. it looks for LLVM 7 tools relative to the clang 7 executable). For this reason all the plugin compilers are wrapped together with their build tools. Bambu only supports 32-bit compilers as front ends.

Another problem is that bambu depends on a lot of executables at runtime. This PR solves that by adding a wrapper that sets a `PATH` which contains the dependencies.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244062
base-commit: f56313f886d2b4af5c6d6a42777ead451c5c489e

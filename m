From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgee: clean up
Date: Sat, 25 Feb 2023 01:35:21 +0000
Message-ID: <218130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218130
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- format the expression (one dependency per line)
- re-order the expression
- use finalAttrs
- shove environment variables to env

I initially wanted to enable building docs but that just fails (both from tarball and git) and I could not be bothered to try to fix it when the build system will be eventually replaced.
```
make[2]: Entering directory '/build/libgee/doc'
/nix/store/rvb6yj6zw1vdil5w4hbm0nvc27r7shn1-vala-0.56.3/bin/valadoc -o gee-0.8/ --wiki ./ --force -b .. ../gee/*.vala
arraylist.vala:28.7-28.15: error: The symbol `Utils' could not be found
arraylist.vala:28.7-28.22: error: The namespace name `Gee.Utils.Assume' could not be found
linkedlist.vala:28.7-28.15: error: The symbol `Utils' could not be found
linkedlist.vala:28.7-28.22: error: The namespace name `Gee.Utils.Assume' could not be found
unrolledlinkedlist.vala:23.7-23.15: error: The symbol `Utils' could not be found
unrolledlinkedlist.vala:23.7-23.22: error: The namespace name `Gee.Utils.Assume' could not be found
Failed: 6 error(s), 0 warning(s)
```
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218130
base-commit: 568db3e44723d02431ba0e83321f64f17e3d5d51

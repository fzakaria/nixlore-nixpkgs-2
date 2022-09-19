From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lispPackages_new: 2021-12-30 -> 2022-07-08
Date: Mon, 19 Sep 2022 20:13:45 +0000
Message-ID: <191961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191961
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the instructions to update `lispPackages_new` to the latest Quicklisp release. The result is included in this PR.

(Hey, I didn't notice `lispPackages_new` before, it seems to work really well, great work!!)

### Test results

SBCL tests:

    $ (cd test;  sbcl --script test.lisp sbcl)
    Testing sbcl on 16 cores
    [85/395] ERROR cl-ppcre-test
    [105/395] ERROR cl-protobufs
    [257/395] ERROR cl-postgres_slash_tests
    [313/395] ERROR nyxt
    [316/395] ERROR s-sql_slash_tests
    [379/395] ERROR simple-date_slash_postgres-glue
    [382/395] ERROR mgl
    [389/395] ERROR xpath_slash_test
    [395/395] OK varjo
    Done (387/395).

    8 Errors:
      cl-ppcre-test: 1
      cl-protobufs: 1
      cl-postgres_slash_tests: 1
      nyxt: 1
      s-sql_slash_tests: 1
      simple-date_slash_postgres-glue: 1
      mgl: 1
      xpath_slash_test: 1

CCL tests:

    $ (cd test;  sbcl --script test.lisp ccl)
    Testing ccl on 16 cores
    [86/395] ERROR cl-ppcre-test
    [103/395] ERROR cl-protobufs
    [165/395] ERROR cl-postgres_slash_tests
    [292/395] ERROR nbd
    [315/395] ERROR nyxt
    [319/395] ERROR s-sql_slash_tests
    [337/395] ERROR mgl
    [367/395] ERROR stumpwm
    [371/395] ERROR simple-date_slash_postgres-glue
    [385/395] ERROR woo
    [386/395] ERROR xpath_slash_test
    [394/395] ERROR varjo
    [395/395] OK cxml_slash_test
    Done (383/395).

    12 Errors:
      cl-ppcre-test: 1
      cl-protobufs: 1
      cl-postgres_slash_tests: 1
      nbd: 1
      nyxt: 1
      s-sql_slash_tests: 1
      mgl: 1
      stumpwm: 1
      simple-date_slash_postgres-glue: 1
      woo: 1
      xpath_slash_test: 1
      varjo: 1

###### Description of changes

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191961
base-commit: 1001dd40b8ad8f1858300becff62d9b91cf667f3

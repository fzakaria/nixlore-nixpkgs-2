From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writers.makePythonWriter: fix cross compile
Date: Fri, 26 Aug 2022 00:49:51 +0000
Message-ID: <188338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188338
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
The check script needs to run at build time. Add a new argument to `makePythonWriter` for the appropriate `buildPackages` version of `pythonPackages`, and use this to run the check script.

After this change, these two lines in `nix repl` will now complete successfully.
```
nix-repl> :b writers.writePython3 "test-script" {} "print('Hello!')\n"

nix-repl> :b pkgsCross.aarch64-multiplatform.writers.writePython3 "test-script" {} "print('Hello!')\n"
```
Before, the second line would fail like this:
```
error: builder for '/nix/store/0yidrsfnlhhh4jn4xca58fz7666q74zy-test-script.drv' failed with exit code 2;
       last 2 log lines:
       > /nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/bin/.flake8-wrapped: /nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/bin/flake8: line 3: syntax error near unexpected token `lambda'
       > /nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/bin/.flake8-wrapped: /nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/bin/flake8: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/bin/flake8';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/5jgqfaqxsjjfidm1favliblann879d1q-python3.10-flake8-5.0.4-aarch64-unknown-linux-gnu/lib/python3.10/site-packages','/nix/store/ckdq3han6zsm5s3n8rwxagbxh53fw171-python3.10-mccabe-0.7.0-aarch64-unknown-linux-gnu/lib/python3.10/site-packages','/nix/store/968bgf17i3id7zq4pj4zn2qfiyqzx1fr-python3.10-pycodestyle-2.9.1-aarch64-unknown-linux-gnu/lib/python3.10/site-packages','/nix/store/iqg6xfg3ymmh1r7a67zd6n4kn3bvb88p-python3.10-pyflakes-2.5.0-aarch64-unknown-linux-gnu/lib/python3.10/site-packages'], site._init_pathinfo());'
       For full logs, run 'nix log /nix/store/0yidrsfnlhhh4jn4xca58fz7666q74zy-test-script.drv'.
[0 built (1 failed)]
```
I ran into this problem trying to cross compile `nitter`, which uses `writePython3` in its module.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188338
base-commit: f6c433d5a61bb05c675562a1988d0a8177f3f9a1

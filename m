From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python3Packages.sqlalchemy: 1.4.45 -> 1.4.46"
Date: Mon, 23 Jan 2023 23:22:35 +0000
Message-ID: <212329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212329
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 915fd5f93cd3ffbf0eb3f629b3dd2edfed56f5c2.

This fixes the buildbot package from the following error:

    error: builder for '/nix/store/i7chps5jxa0q2ymzjbkgh1rgdzdhzfzq-python3.10-buildbot-3.7.0.drv' failed with exit code 1;
    last 25 log lines:
    > ===============================================================================
    > [SKIPPED]
    > Need to install hvac to test VaultAuthenticatorToken
    >
    > buildbot.test.unit.test_secret_in_hvac.TestSecretInVaultAuthenticatorToken.test_authenticate
    > ===============================================================================
    > [SKIPPED]
    > unidiff is required for GitDiffInfo tests
    >
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_complex_diff
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_diff_failure
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_empty_diff
    > buildbot.test.unit.test_steps_git_diffinfo.TestDiffInfo.test_merge_base_failure
    > ===============================================================================
    > [ERROR]
    > Traceback (most recent call last):
    >   File "/nix/store/2m4mif9lkr2afl829asqq7mi94q0d73z-python3.10-twisted-22.10.0/lib/python3.10/site-packages/twisted/trial/_synctest.py", line 1068, in run
    >     warnings.warn_explicit(**w)
    > sqlalchemy.exc.RemovedIn20Warning: Deprecated API features detected! These feature(s) are not compatible with SQLAlchemy 2.0. To prevent incompatible upgrades prior to updating applications, ensure requirements files are pinned to "sqlalchemy<2.0". Set environment variable SQLALCHEMY_WARN_20=1 to show all deprecation warnings.  Set environment variable SQLALCHEMY_SILENCE_UBER_WARNING=1 to silence this message. (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9) (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9)

###### Description of changes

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212329
base-commit: 67dc1e7751998db835c49b9085777c5c4249977a

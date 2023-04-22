From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: odoo
Date: Sat, 22 Apr 2023 06:00:55 +0000
Message-ID: <227549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227549
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

odoo Failed to build,  seems like it's because one of hypothesis's unit test failed.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_INSECURE=1 nix-shell -p odoo`

### Expected behavior

Success into the shell with odoo

### Screenshots
```
error: builder for '/nix/store/829rabm98zlmrsdcagrsz7bbbr8ja9g1-python3.10-hypothesis-6.68.2.drv' failed with exit code 1;
last 10 log lines:
> 38.19s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_lists_of_tuples_first_element_sampled_from
> 37.54s call     hypothesis-python/tests/cover/test_simple_collections.py::test_sets_of_fixed_length[7]
> 35.89s call     hypothesis-python/tests/cover/test_stateful.py::test_can_run_with_no_db
> 31.97s call     hypothesis-python/tests/cover/test_simple_collections.py::test_sets_of_fixed_length[6]
> 31.24s call     hypothesis-python/tests/cover/test_simple_collections.py::test_dictionaries_of_fixed_length[8]
> 30.31s call     hypothesis-python/tests/cover/test_validation.py::test_does_not_error_if_min_size_is_bigger_than_default_size
> =========================== short test summary info ============================
> FAILED tests/cover/test_stateful.py::test_initialize_rule_populate_bundle - AssertionError: assert 'Falsifying e...10/abc.py:123' == 'Falsifying e...te...
> ======= 1 failed, 2831 passed, 2 skipped, 1 xfailed in 561.15s (0:09:21) =======
> /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 1594: pop_var_context: head of shell_variables not a function context
For full logs, run 'nix log /nix/store/829rabm98zlmrsdcagrsz7bbbr8ja9g1-python3.10-hypothesis-6.68.2.drv'.
error: 1 dependencies of derivation '/nix/store/r3fj190ljilrzkh3v1f9xchmgn47vrb8-python3.10-anyio-3.6.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zv7mb036kn6ddp0v5jj1c9760b5wk4kw-python3.10-argon2-cffi-21.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2b5m8i8x98svblk5p49basrzvq4chv59-python3.10-h2-4.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/835y9lnlil1zwcrn6x7bq1qwn1gdl0pa-python3.10-subunit-1.4.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bhj03jrxfsm7z2dfjwyf4q8dz1pc7nsq-python3.10-xmlsec-1.3.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0jij6g6xfvzcng1mmxrvxrzv4h58zk52-python3.10-passlib-1.7.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pql5b3x251vz6amn3wa601dfb3yw5mb7-odoo-15.0.20230317.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j6dy1ib0ypj7ir4fnmvpv8ki56fliwdp-unit-script-odoo-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kk34dqczbcx9l5rq4n7li43ynslvwm38-unit-odoo.service.drv' failed to build
```
### Additional context

I tried to skip the test step as following, and it worked this time:
```
services.odoo.package = pkgs.odoo.overrideAttrs (old: { doCheck = false; });
```
### Notify maintainers

@mkg20001

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230412.fe2ecaf`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.13.3`
- nixpkgs: `/nix/store/smqnlsl2d5b0ig64dp61hf0hjn5f91bg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227549

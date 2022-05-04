From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python310Packages.pylsp-mypy` build fail
Date: Wed, 04 May 2022 12:25:40 +0000
Message-ID: <171524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `pylsp-mypy` package does not build for Python 3.10.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the `python310Packages.pylsp-mypy` to the Nix installation
2. rebuild

### Expected behavior
The packages is built successfully

### Screenshots
```console
error: builder for '/nix/store/ryw9rl7wl7qwjapk0wnvmm2c5fynmv8h-python3.10-pylsp-mypy-0.5.7.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/l2pcq9csf136rc04r5sw96nmm5pv0l7h-python3-3.10.4/lib/python3.10/unittest/mock.py:910: AssertionError
       > =============================== warnings summary ===============================
       > test/test_plugin.py::test_plugin
       >   /nix/store/a6lz4iviybfscmjig76xaajwmqdzlxr0-python3.10-yapf-0.32.0/lib/python3.10/site-packages/yapf/yapflib/errors.py:16: PendingDeprecationWarning: lib2to3 package is deprecated and may not be able to parse Python 3.10+
       >     from lib2to3.pgen2 import tokenize
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_plugin.py::test_option_overrides_dmypy - AssertionError: exp...
       > ============= 1 failed, 9 passed, 1 deselected, 1 warning in 1.86s =============
       For full logs, run 'nix log /nix/store/ryw9rl7wl7qwjapk0wnvmm2c5fynmv8h-python3.10-pylsp-mypy-0.5.7.drv'.
error: 1 dependencies of derivation '/nix/store/iws0n4pblazj89xbnwr9qmz0mddnknmk-python3-3.10.4-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mp2z32v8i6z197j7hjcwp6njpsfz4nsm-nix-shell-env.drv' failed to build
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@cpcloud @jonringer 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(gaetan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171524

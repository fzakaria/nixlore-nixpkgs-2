From: "qaristote" <qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python3Packages.sqlalchemy-continuum`
Date: Thu, 16 Feb 2023 21:15:10 +0000
Message-ID: <216696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216696
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```console
$ nix build nixpkgs#python3Packages.sqlalchemy-continuum
```
### Build log
```console
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
rootdir: /build/SQLAlchemy-Continuum-1.3.14
collecting ... ^Mcollecting 0 items                                                             ^Mcollecting 276 items                                                 >

==================================== ERRORS ====================================
_________________ ERROR collecting tests/plugins/test_flask.py _________________
ImportError while importing test module '/build/SQLAlchemy-Continuum-1.3.14/tests/plugins/test_flask.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/0pyymzxf7n0fzpaqnvwv92ab72v3jq8d-python3-3.10.9/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/plugins/test_flask.py:5: in <module>
    from flask_sqlalchemy import SQLAlchemy, _SessionSignalEvents
E   ImportError: cannot import name '_SessionSignalEvents' from 'flask_sqlalchemy' (/nix/store/1pkvi1vy9hxkngbva3jy9pz7kh0z3h3k-python3.10-Flask-SQLAlchemy-3.0.2/lib/p>
=============================== warnings summary ===============================
sqlalchemy_continuum/plugins/flask.py:25
  /build/SQLAlchemy-Continuum-1.3.14/sqlalchemy_continuum/plugins/flask.py:25: DeprecationWarning: '_app_ctx_stack' is deprecated and will be remoevd in Flask 2.3.
    from flask.globals import _app_ctx_stack, _request_ctx_stack

sqlalchemy_continuum/plugins/flask.py:25
  /build/SQLAlchemy-Continuum-1.3.14/sqlalchemy_continuum/plugins/flask.py:25: DeprecationWarning: '_request_ctx_stack' is deprecated and will be remoevd in Flask 2.3.
    from flask.globals import _app_ctx_stack, _request_ctx_stack

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/plugins/test_flask.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 2.37s =========================
/nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context

```
### Additional context

This also breaks the build of `python3Packages.ihatemoney` which relies on this package.

### Notify maintainers

@symphorien (`ihatemoney`)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.10, NixOS, 23.05 (Stoat), 23.05.20230215.6d33e5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(qaristote): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216696

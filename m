From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.fixtures: fix build
Date: Fri, 12 Feb 2021 05:13:37 +0000
Message-ID: <112854.c777977387@nixpkgs.nixlore.dev>
In-Reply-To: <112854@nixpkgs.nixlore.dev>
References: <112854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112854#issuecomment-777977387
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've been working on a new feature for my bot to try to build subsets of big PRs and this one came at the perfect time for local testing.

It looks like `pyopnsense` might be failing here with the following message from my testing
```
==================================== ERRORS ====================================
_______________ ERROR collecting pyopnsense/tests/test_client.py _______________
ImportError while importing test module '/build/pyopnsense-0.3.0/pyopnsense/tests/test_client.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/3qsj5r2w2z0dqj7ri70jifaq5ks3rc42-python3-3.9.1/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
pyopnsense/tests/test_client.py:25: in <module>
    from pyopnsense.tests import base
pyopnsense/tests/base.py:18: in <module>
    import fixtures
/nix/store/hd7dcbrzn8vxrx1mmya3yl7wh25awy00-python3.9-fixtures-3.0.0/lib/python3.9/site-packages/fixtures/__init__.py:81: in <module>
    from fixtures.fixture import (
/nix/store/hd7dcbrzn8vxrx1mmya3yl7wh25awy00-python3.9-fixtures-3.0.0/lib/python3.9/site-packages/fixtures/fixture.py:29: in <module>
    from testtools.compat import (
E   ModuleNotFoundError: No module named 'testtools'
=========================== short test summary info ============================
```

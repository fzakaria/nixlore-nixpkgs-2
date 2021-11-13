From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 13:44:46 +0000
Message-ID: <145752.c968071080@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968071080
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```pytb
__________________ ERROR collecting ast3/tests/test_basics.py __________________
ImportError while importing test module '/build/source/ast3/tests/test_basics.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/iy1s2ib1pcfr26la2bxw0bial6ailmgy-python3-3.9.8/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
ast3/tests/test_basics.py:5: in <module>
    from typed_ast import _ast3
E   ImportError: /nix/store/1dsvb2lj7qg17mdkbyxymg6i3hlhxgpm-python3.9-typed-ast-1.4.3/lib/python3.9/site-packages/typed_ast/_ast3.cpython-39-x86_64-linux-gnu.so: undefined symbol: _PyUnicode_DecodeUnicodeEscape
```
Fixed by updating typed-ast.

@ofborg build python39.tests python3Packages.argh python3Packages.aiohttp python3Packages.freezegun

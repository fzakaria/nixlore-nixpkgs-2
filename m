From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grab-site: 2.1.16 -> 2.1.19
Date: Sat, 20 Jun 2020 02:56:36 +0000
Message-ID: <91141.c646926702@nixpkgs.nixlore.dev>
In-Reply-To: <91141@nixpkgs.nixlore.dev>
References: <91141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91141#issuecomment-646926702
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, the namedlist build failure on Python 3.8
```

running install tests
============================= test session starts ==============================
platform linux -- Python 3.8.3, pytest-5.4.3, py-1.8.1, pluggy-0.13.1
rootdir: /build/namedlist-1.7
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
___________________ ERROR collecting test/test_namedlist.py ____________________
test/test_namedlist.py:44: in <module>
    TestNL0 = namedlist('TestNL0', '')
/nix/store/83mqllma2scrkvhp68bd0mh42x7rdmp5-python3.8-namedlist-1.7/lib/python3.8/site-packages/namedlist.py:381: in namedlist
    type_dict = {'__init__': _make_fn('__init__', _nl_init, fields, defaults),
/nix/store/83mqllma2scrkvhp68bd0mh42x7rdmp5-python3.8-namedlist-1.7/lib/python3.8/site-packages/namedlist.py:180: in _make_fn
    code = compile(module_node, '<string>', 'exec')
E   TypeError: required field "posonlyargs" missing from arguments
=============================== warnings summary ===============================
/nix/store/83mqllma2scrkvhp68bd0mh42x7rdmp5-python3.8-namedlist-1.7/lib/python3.8/site-packages/namedlist.py:233
  /nix/store/83mqllma2scrkvhp68bd0mh42x7rdmp5-python3.8-namedlist-1.7/lib/python3.8/site-packages/namedlist.py:233: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated since Python 3.3, and in 3.9 it will stop working
    if isinstance(field_names, _collections.Mapping):

-- Docs: https://docs.pytest.org/en/latest/warnings.html
=========================== short test summary info ============================
ERROR test/test_namedlist.py - TypeError: required field "posonlyargs" missin...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.30s ==========================
builder for '/nix/store/wiyfxqljpfcd6wphpb2sfjj7y1b400ch-python3.8-namedlist-1.7.drv' failed with exit code 2
```

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Thu, 17 Feb 2022 09:03:47 +0000
Message-ID: <160441.c1042719424@nixpkgs.nixlore.dev>
In-Reply-To: <160441@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#issuecomment-1042719424
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's _almost_ working. The package includes a C++ bit that is [compiled and linked via distutils](https://github.com/libffcv/ffcv/blob/89dc2fabd59f85aab5826b294bc0d34eb236cea4/setup.py#L36-L37) called `ffcv._libffcv`. That builds fine, but the tests don't seem to find it in PYTHONPATH:
```
____________________ ERROR collecting tests/test_writer.py _____________________
ImportError while importing test module '/build/source/tests/test_writer.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
...
ffcv/libffcv.py:5: in <module>
    import ffcv._libffcv
E   ModuleNotFoundError: No module named 'ffcv._libffcv'
```
Anyone have any idea what could be going on here? IIRC @jonringer you mentioned something about this (or maybe it was cython?) a while back?

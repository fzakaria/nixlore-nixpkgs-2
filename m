From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysam: add libdeflate and enable tests
Date: Sun, 18 Oct 2020 13:23:03 +0000
Message-ID: <100823.c711167544@nixpkgs.nixlore.dev>
In-Reply-To: <100823@nixpkgs.nixlore.dev>
References: <100823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100823#issuecomment-711167544
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   preCheck = ''
>     rm -r pysam
>   '';
> ```
Added this and pytest stopped finding any test.
```
============================= test session starts ==============================
platform linux -- Python 3.8.6, pytest-5.4.3, py-1.9.0, pluggy-0.13.1 -- /nix/store/346skv0d24rqnf4npknbp9h5bs14j8zy-python3-3.8.6/bin/python3.8
cachedir: .pytest_cache
rootdir: /build/source, inifile: setup.cfg, testpaths: pysam, tests
collected 0 items                                                              

============================ no tests ran in 0.00s =============================
ERROR: file not found: pysam
```
Then adding `pytestFlagsArray = [ "tests/" ];` fails with:
```
Traceback:
tests/test_samtools_python.py:1: in <module>
    import pysam
pysam.py:1: in <module>
    raise ImportError('''calling "import pysam" from the source directory is not supported - please import pysam from somewhere else.''')
E   ImportError: calling "import pysam" from the source directory is not supported - please import pysam from somewhere else.
```
This happens because tests are launched with `../python -m pytest ...` and pysam seems to not like to be loaded this way.
Oddly enough running the exact same command with `pytest ...` instead of `python -m pytest` works.

I feel I'm getting deeper and deeper into rabbit holes with this... Can I somehow tell nix to use the pytest command instead of `python -m pytest` without overriding `pytestCheckPhase` and losing the benefits of `disabledTests` ?

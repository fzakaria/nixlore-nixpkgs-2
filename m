From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Sat, 10 Dec 2022 17:23:57 +0000
Message-ID: <205127.c1345340169@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1345340169
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 8d7cc9cac9ecdf95f554c5ea7ca15118baa06c39 `python3Packages.certifi: use system ca-bundle` broke `python3Packages.scikit-build` tests in `staging` and `staging-next`:
```
$ nix build --no-link -f. -L python3Packages.scikit-build
...
python3.10-scikit-build> ==================================== ERRORS ====================================
python3.10-scikit-build> _____________________ ERROR collecting tests/test_setup.py _____________________
python3.10-scikit-build> tests/test_setup.py:329: in <module>
python3.10-scikit-build>     @pytest.mark.skipif(not is_site_reachable("https://pypi.org/simple/cmake/"), reason="pypi.org website not reachable")
python3.10-scikit-build>         CMAKE_INSTALL_DIR = <function CMAKE_INSTALL_DIR at 0x7ffff4b30280>
python3.10-scikit-build>         SKBUILD_DIR = <function SKBUILD_DIR at 0x7ffff4b300d0>
python3.10-scikit-build>         SKBuildError = <class 'skbuild.exceptions.SKBuildError'>
python3.10-scikit-build>         __builtins__ = <builtins>
python3.10-scikit-build>         __cached__ = '/build/scikit-build-0.15.0/tests/__pycache__/test_setup.cpython-310.pyc'
python3.10-scikit-build>         __doc__    = 'test_setup\n----------------------------------\n\nTests for `skbuild.setup` function.\n'
python3.10-scikit-build>         __file__   = '/build/scikit-build-0.15.0/tests/test_setup.py'
python3.10-scikit-build>         __loader__ = <_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff6a40a60>
python3.10-scikit-build>         __name__   = 'tests.test_setup'
python3.10-scikit-build>         __package__ = 'tests'
...
```

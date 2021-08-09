From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: 3.10.0b3 -> 3.10.0rc1
Date: Mon, 09 Aug 2021 00:43:55 +0000
Message-ID: <133208.c894886355@nixpkgs.nixlore.dev>
In-Reply-To: <133208@nixpkgs.nixlore.dev>
References: <133208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133208#issuecomment-894886355
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pytest still fails, but support will likely be part of its next release.

https://github.com/pytest-dev/pytest/commit/a7416a535af4ca5ab3c1a77af2c19e7729212760
```

=================================== FAILURES ===================================
____________________ test_errors_in_xfail_skip_expressions _____________________

pytester = <Pytester PosixPath('/build/pytest-of-nixbld/pytest-0/test_errors_in_xfail_skip_expressions0')>

    def test_errors_in_xfail_skip_expressions(pytester: Pytester) -> None:
        pytester.makepyfile(
            """
            import pytest
            @pytest.mark.skipif("asd")
            def test_nameerror():
                pass
            @pytest.mark.xfail("syntax error")
            def test_syntax():
                pass

            def test_func():
                pass
        """
        )
        result = pytester.runpytest()
        markline = "                ^"
        pypy_version_info = getattr(sys, "pypy_version_info", None)
        if pypy_version_info is not None and pypy_version_info < (6,):
            markline = markline[5:]
        elif sys.version_info >= (3, 8) or hasattr(sys, "pypy_version_info"):
            markline = markline[4:]
>       result.stdout.fnmatch_lines(
            [
                "*ERROR*test_nameerror*",
                "*evaluating*skipif*condition*",
                "*asd*",
                "*ERROR*test_syntax*",
                "*evaluating*xfail*condition*",
                "    syntax error",
                markline,
                "SyntaxError: invalid syntax",
                "*1 pass*2 errors*",
            ]
        )
E       Failed: nomatch: '*ERROR*test_nameerror*'
E           and: '============================= test session starts =============================='
E           and: 'platform linux -- Python 3.10.0rc1, pytest-6.2.4, py-1.10.0, pluggy-0.13.1'
E           and: 'rootdir: /build/pytest-of-nixbld/pytest-0/test_errors_in_xfail_skip_expressions0'
E           and: 'collected 3 items'
E           and: ''
E           and: 'test_errors_in_xfail_skip_expressions.py EE.                             [100%]'
E           and: ''
E           and: '==================================== ERRORS ===================================='
E       fnmatch: '*ERROR*test_nameerror*'
E          with: '_______________________ ERROR at setup of test_nameerror _______________________'
E       nomatch: '*evaluating*skipif*condition*'
E           and: "name 'asd' is not defined"
E           and: ''
E           and: 'During handling of the above exception, another exception occurred:'
E       fnmatch: '*evaluating*skipif*condition*'
E          with: "Error evaluating 'skipif' condition"
E       fnmatch: '*asd*'
E          with: '    asd'
E       nomatch: '*ERROR*test_syntax*'
E           and: "NameError: name 'asd' is not defined"
E       fnmatch: '*ERROR*test_syntax*'
E          with: '________________________ ERROR at setup of test_syntax _________________________'
E       nomatch: '*evaluating*xfail*condition*'
E           and: 'invalid syntax. Perhaps you forgot a comma? (<xfail condition>, line 1)'
E           and: ''
E           and: 'During handling of the above exception, another exception occurred:'
E       fnmatch: '*evaluating*xfail*condition*'
E          with: "Error evaluating 'xfail' condition"
E       exact match: '    syntax error'
E       nomatch: '            ^'
E           and: '     ^'
E           and: 'SyntaxError: invalid syntax'
E           and: '=========================== short test summary info ============================'
E           and: 'ERROR test_errors_in_xfail_skip_expressions.py::test_nameerror'
E           and: 'ERROR test_errors_in_xfail_skip_expressions.py::test_syntax'
E           and: '========================= 1 passed, 2 errors in 0.02s =========================='
E       remains unmatched: '            ^'

/build/pytest-6.2.4/testing/test_skipping.py:1131: Failed
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.10.0rc1, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /build/pytest-of-nixbld/pytest-0/test_errors_in_xfail_skip_expressions0
collected 3 items

test_errors_in_xfail_skip_expressions.py EE.                             [100%]

==================================== ERRORS ====================================
_______________________ ERROR at setup of test_nameerror _______________________
name 'asd' is not defined

During handling of the above exception, another exception occurred:
Error evaluating 'skipif' condition
    asd
NameError: name 'asd' is not defined
________________________ ERROR at setup of test_syntax _________________________
invalid syntax. Perhaps you forgot a comma? (<xfail condition>, line 1)

During handling of the above exception, another exception occurred:
Error evaluating 'xfail' condition
    syntax error
     ^
SyntaxError: invalid syntax
=========================== short test summary info ============================
ERROR test_errors_in_xfail_skip_expressions.py::test_nameerror
ERROR test_errors_in_xfail_skip_expressions.py::test_syntax
========================= 1 passed, 2 errors in 0.02s ==========================
=========================== short test summary info ============================
FAILED testing/test_skipping.py::test_errors_in_xfail_skip_expressions - Fail...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
```

From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: 21.5b1 -> 21.6b0
Date: Sun, 13 Jun 2021 06:20:40 +0000
Message-ID: <126642.c860160684@nixpkgs.nixlore.dev>
In-Reply-To: <126642@nixpkgs.nixlore.dev>
References: <126642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126642#issuecomment-860160684
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I though we're missing  `typed-ast>=1.4.2; python_version < '3.8'` among the not always required packages but if I do change to `++ lib.optional (pythonOlder "3.8") typed-ast;` I get 4 failing tests. I think all are related to formatting files with python2 syntax.

Should we leave a comment that `typed-ast` is actually required or is this obvious to others?
```
AssertionError: cannot use --safe with this file; failed to parse source file.  AST error message: The requested source code has invalid Python 3 syntax.
If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.
```
Click to toggle test log
```
============================= test session starts ==============================
platform linux -- Python 3.9.4, pytest-6.2.3, py-1.10.0, pluggy-0.13.1
rootdir: /build/black-21.6b0, configfile: pyproject.toml
collected 222 items / 1 deselected / 221 selected                              

tests/test_black.py .......................F............................ [ 23%]
............................s........................x.x.x.....          [ 52%]
tests/test_blackd.py .............                                       [ 57%]
tests/test_format.py ............................................FFF.... [ 80%]
...................................                                      [ 96%]
tests/test_primer.py .......                                             [100%]

=================================== FAILURES ===================================
________________ BlackTestCase.test_docstring_reformat_for_py27 ________________

self = <tests.test_black.BlackTestCase testMethod=test_docstring_reformat_for_py27>

    @pytest.mark.python2
    def test_docstring_reformat_for_py27(self) -> None:
        """
        Check that stripping trailing whitespace from Python 2 docstrings
        doesn't trigger a "not equivalent to source" error
        """
        source = (
            b'def foo():\r\n    """Testing\r\n    Testing """\r\n    print "Foo"\r\n'
        )
        expected = 'def foo():\n    """Testing\n    Testing"""\n    print "Foo"\n'

        result = CliRunner().invoke(
            black.main,
            ["-", "-q", "--target-version=py27"],
            input=BytesIO(source),
        )

>       self.assertEqual(result.exit_code, 0)
E       AssertionError: 123 != 0

/build/black-21.6b0/tests/test_black.py:2082: AssertionError
________ TestSimpleFormat.test_simple_format_py2_0_numeric_literals_py2 ________

src = '#!/usr/bin/env python2.7\n\nx = 123456789L\nx = 123456789l\nx = 123456789\nx = 0xb1acc\n'
dst = '#!/usr/bin/env python2.7\n\nx = 123456789L\nx = 123456789L\nx = 123456789\nx = 0xB1ACC\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
>           src_ast = parse_ast(src)

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1047:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2.7\n\nx = 123456789L\nx = 123456789l\nx = 123456789\nx = 0xb1acc\n'

    def parse_ast(src: str) -> Union[ast.AST, ast3.AST, ast27.AST]:
        filename = "<unknown>"
        if sys.version_info >= (3, 8):
            # TODO: support Python 4+ ;)
            for minor_version in range(sys.version_info[1], 4, -1):
                try:
                    return ast.parse(src, filename, feature_version=(3, minor_version))
                except SyntaxError:
                    continue
        else:
            for feature_version in (7, 6):
                try:
                    return ast3.parse(src, filename, feature_version=feature_version)
                except SyntaxError:
                    continue
        if ast27.__name__ == "ast":
>           raise SyntaxError(
                "The requested source code has invalid Python 3 syntax.\n"
                "If you are trying to format Python 2 files please reinstall Black"
                " with the 'python2' extra: `python3 -m pip install black[python2]`."
            )
E           SyntaxError: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/parsing.py:125: SyntaxError

During handling of the above exception, another exception occurred:

a = (<tests.test_format.TestSimpleFormat testMethod=test_simple_format_py2_0_numeric_literals_py2>,)

    @wraps(func)
    def standalone_func(*a):
>       return func(*(a + p.args), **p.kwargs)

/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:533:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:81: in dummy_func
    return orgfunc(*args, **kwargs)
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/build/black-21.6b0/tests/test_format.py:121: in test_simple_format_py2
    self.check_file(filename, DEFAULT_MODE)
/build/black-21.6b0/tests/test_format.py:144: in check_file
    black.assert_equivalent(source, actual)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2.7\n\nx = 123456789L\nx = 123456789l\nx = 123456789\nx = 0xb1acc\n'
dst = '#!/usr/bin/env python2.7\n\nx = 123456789L\nx = 123456789L\nx = 123456789\nx = 0xB1ACC\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
            src_ast = parse_ast(src)
        except Exception as exc:
>           raise AssertionError(
                "cannot use --safe with this file; failed to parse source file.  AST"
                f" error message: {exc}"
            )
E           AssertionError: cannot use --safe with this file; failed to parse source file.  AST error message: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1049: AssertionError
______________ TestSimpleFormat.test_simple_format_py2_1_python2 _______________

src = '#!/usr/bin/env python2\n\nimport sys\n\nprint >> sys.stderr , "Warning:" ,\nprint >> sys.stderr , "this is a blast fr..._globals, _locals)):\n    exec ur"print \'hi from exec!\'" in _globals, _locals\n\n\nfunction((globals(), locals()))\n'
dst = '#!/usr/bin/env python2\n\nimport sys\n\nprint >>sys.stderr, "Warning:",\nprint >>sys.stderr, "this is a blast from th..._globals, _locals)):\n    exec ur"print \'hi from exec!\'" in _globals, _locals\n\n\nfunction((globals(), locals()))\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
>           src_ast = parse_ast(src)

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1047:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2\n\nimport sys\n\nprint >> sys.stderr , "Warning:" ,\nprint >> sys.stderr , "this is a blast fr..._globals, _locals)):\n    exec ur"print \'hi from exec!\'" in _globals, _locals\n\n\nfunction((globals(), locals()))\n'

    def parse_ast(src: str) -> Union[ast.AST, ast3.AST, ast27.AST]:
        filename = "<unknown>"
        if sys.version_info >= (3, 8):
            # TODO: support Python 4+ ;)
            for minor_version in range(sys.version_info[1], 4, -1):
                try:
                    return ast.parse(src, filename, feature_version=(3, minor_version))
                except SyntaxError:
                    continue
        else:
            for feature_version in (7, 6):
                try:
                    return ast3.parse(src, filename, feature_version=feature_version)
                except SyntaxError:
                    continue
        if ast27.__name__ == "ast":
>           raise SyntaxError(
                "The requested source code has invalid Python 3 syntax.\n"
                "If you are trying to format Python 2 files please reinstall Black"
                " with the 'python2' extra: `python3 -m pip install black[python2]`."
            )
E           SyntaxError: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/parsing.py:125: SyntaxError

During handling of the above exception, another exception occurred:

a = (<tests.test_format.TestSimpleFormat testMethod=test_simple_format_py2_1_python2>,)

    @wraps(func)
    def standalone_func(*a):
>       return func(*(a + p.args), **p.kwargs)

/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:533:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:81: in dummy_func
    return orgfunc(*args, **kwargs)
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/build/black-21.6b0/tests/test_format.py:121: in test_simple_format_py2
    self.check_file(filename, DEFAULT_MODE)
/build/black-21.6b0/tests/test_format.py:144: in check_file
    black.assert_equivalent(source, actual)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2\n\nimport sys\n\nprint >> sys.stderr , "Warning:" ,\nprint >> sys.stderr , "this is a blast fr..._globals, _locals)):\n    exec ur"print \'hi from exec!\'" in _globals, _locals\n\n\nfunction((globals(), locals()))\n'
dst = '#!/usr/bin/env python2\n\nimport sys\n\nprint >>sys.stderr, "Warning:",\nprint >>sys.stderr, "this is a blast from th..._globals, _locals)):\n    exec ur"print \'hi from exec!\'" in _globals, _locals\n\n\nfunction((globals(), locals()))\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
            src_ast = parse_ast(src)
        except Exception as exc:
>           raise AssertionError(
                "cannot use --safe with this file; failed to parse source file.  AST"
                f" error message: {exc}"
            )
E           AssertionError: cannot use --safe with this file; failed to parse source file.  AST error message: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1049: AssertionError
______ TestSimpleFormat.test_simple_format_py2_2_python2_unicode_literals ______

src = '#!/usr/bin/env python2\nfrom __future__ import unicode_literals as _unicode_literals\nfrom __future__ import absolute_import\nfrom __future__ import print_function as lol, with_function\n\nu\'hello\'\nU"hello"\nUr"hello"\n'
dst = '#!/usr/bin/env python2\nfrom __future__ import unicode_literals as _unicode_literals\nfrom __future__ import absolute_import\nfrom __future__ import print_function as lol, with_function\n\n"hello"\n"hello"\nr"hello"\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
>           src_ast = parse_ast(src)

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1047:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2\nfrom __future__ import unicode_literals as _unicode_literals\nfrom __future__ import absolute_import\nfrom __future__ import print_function as lol, with_function\n\nu\'hello\'\nU"hello"\nUr"hello"\n'

    def parse_ast(src: str) -> Union[ast.AST, ast3.AST, ast27.AST]:
        filename = "<unknown>"
        if sys.version_info >= (3, 8):
            # TODO: support Python 4+ ;)
            for minor_version in range(sys.version_info[1], 4, -1):
                try:
                    return ast.parse(src, filename, feature_version=(3, minor_version))
                except SyntaxError:
                    continue
        else:
            for feature_version in (7, 6):
                try:
                    return ast3.parse(src, filename, feature_version=feature_version)
                except SyntaxError:
                    continue
        if ast27.__name__ == "ast":
>           raise SyntaxError(
                "The requested source code has invalid Python 3 syntax.\n"
                "If you are trying to format Python 2 files please reinstall Black"
                " with the 'python2' extra: `python3 -m pip install black[python2]`."
            )
E           SyntaxError: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/parsing.py:125: SyntaxError

During handling of the above exception, another exception occurred:

a = (<tests.test_format.TestSimpleFormat testMethod=test_simple_format_py2_2_python2_unicode_literals>,)

    @wraps(func)
    def standalone_func(*a):
>       return func(*(a + p.args), **p.kwargs)

/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:533:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/nix/store/hfwyn64gihhmkkz71a8qhaaag920id7h-python3.9-parameterized-0.8.1/lib/python3.9/site-packages/parameterized/parameterized.py:81: in dummy_func
    return orgfunc(*args, **kwargs)
/nix/store/0y8m1qlzga5f3jc9ya7zz5nivlbby11j-python3-3.9.4/lib/python3.9/unittest/mock.py:1337: in patched
    return func(*newargs, **newkeywargs)
/build/black-21.6b0/tests/test_format.py:121: in test_simple_format_py2
    self.check_file(filename, DEFAULT_MODE)
/build/black-21.6b0/tests/test_format.py:144: in check_file
    black.assert_equivalent(source, actual)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

src = '#!/usr/bin/env python2\nfrom __future__ import unicode_literals as _unicode_literals\nfrom __future__ import absolute_import\nfrom __future__ import print_function as lol, with_function\n\nu\'hello\'\nU"hello"\nUr"hello"\n'
dst = '#!/usr/bin/env python2\nfrom __future__ import unicode_literals as _unicode_literals\nfrom __future__ import absolute_import\nfrom __future__ import print_function as lol, with_function\n\n"hello"\n"hello"\nr"hello"\n'

    def assert_equivalent(src: str, dst: str, *, pass_num: int = 1) -> None:
        """Raise AssertionError if `src` and `dst` aren't equivalent."""
        try:
            src_ast = parse_ast(src)
        except Exception as exc:
>           raise AssertionError(
                "cannot use --safe with this file; failed to parse source file.  AST"
                f" error message: {exc}"
            )
E           AssertionError: cannot use --safe with this file; failed to parse source file.  AST error message: The requested source code has invalid Python 3 syntax.
E           If you are trying to format Python 2 files please reinstall Black with the 'python2' extra: `python3 -m pip install black[python2]`.

/nix/store/0kfsv5hhfzmpvxb5ajidcnb99wqb4r1k-python3.9-black-21.6b0/lib/python3.9/site-packages/black/__init__.py:1049: AssertionError
=============================== warnings summary ===============================
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:107: DeprecationWarning: invalid escape sequence \

tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:111: DeprecationWarning: invalid escape sequence \

tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
tests/test_black.py::BlackTestCase::test_docstring_no_string_normalization
  <unknown>:117: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:163: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:167: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:173: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:160: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:164: DeprecationWarning: invalid escape sequence \

tests/test_format.py::TestSimpleFormat::test_simple_format_15_docstring
  <unknown>:170: DeprecationWarning: invalid escape sequence \

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/test_black.py::BlackTestCase::test_docstring_reformat_for_py27
FAILED tests/test_format.py::TestSimpleFormat::test_simple_format_py2_0_numeric_literals_py2
FAILED tests/test_format.py::TestSimpleFormat::test_simple_format_py2_1_python2
FAILED tests/test_format.py::TestSimpleFormat::test_simple_format_py2_2_python2_unicode_literals
= 4 failed, 213 passed, 1 skipped, 1 deselected, 3 xfailed, 12 warnings in 15.11s =
builder for '/nix/store/iva5api10rdgs37qzdly6ia6zdn0r1hs-python3.9-black-21.6b0.drv' failed with exit code 1
error: build of '/nix/store/iva5api10rdgs37qzdly6ia6zdn0r1hs-python3.9-black-21.6b0.drv' failed
```

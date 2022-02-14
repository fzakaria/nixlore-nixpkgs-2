From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Mon, 14 Feb 2022 23:45:36 +0000
Message-ID: <160067.c1039690954@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1039690954
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic evals checks fail in pytest. Bisected to setuptools 60.9.0 bump, so I stuck with 60.8.2 for now and reported the test failures upstream. https://github.com/pytest-dev/pytest/issues/9688
```
_____________________________ test_version_verbose _____________________________

pytester = <Pytester PosixPath('/build/pytest-of-nixbld/pytest-0/test_version_verbose0')>
pytestconfig = <_pytest.config.Config object at 0x7ffff6a56580>
monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x7ffff39d9ca0>

    def test_version_verbose(pytester: Pytester, pytestconfig, monkeypatch) -> None:
        monkeypatch.delenv("PYTEST_DISABLE_PLUGIN_AUTOLOAD")
        result = pytester.runpytest("--version", "--version")
        assert result.ret == 0
        result.stderr.fnmatch_lines([f"*pytest*{pytest.__version__}*imported from*"])
        if pytestconfig.pluginmanager.list_plugin_distinfo():
>           result.stderr.fnmatch_lines(["*setuptools registered plugins:", "*at*"])
E           Failed: nomatch: '*setuptools registered plugins:'
E               and: 'This is pytest version 6.2.5, imported from /nix/store/jfn7276vsd1l8daa1g14g5qdhdjzn419-python3.9-pytest-6.2.5/lib/python3.9/site-packages/pytest/__init__.py'
E           remains unmatched: '*setuptools registered plugins:'

/build/pytest-6.2.5/testing/test_helpconfig.py:12: Failed
----------------------------- Captured stderr call -----------------------------
This is pytest version 6.2.5, imported from /nix/store/jfn7276vsd1l8daa1g14g5qdhdjzn419-python3.9-pytest-6.2.5/lib/python3.9/site-packages/pytest/__init__.py
=========================== short test summary info ============================
FAILED testing/test_helpconfig.py::test_version_verbose - Failed: nomatch: '*...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
```

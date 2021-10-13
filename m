From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.typical: init at 2.7.9
Date: Wed, 13 Oct 2021 15:30:43 +0000
Message-ID: <141515.rc728192139@nixpkgs.nixlore.dev>
In-Reply-To: <141515.rc728144293@nixpkgs.nixlore.dev>
References: <141515@nixpkgs.nixlore.dev> <141515.rc728144293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141515#discussion_r728192139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/future-typing/default.nix b/pkgs/development/python-modules/future-typing/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-PsClzTzJREyjSfru2omv6g8aOx/P6XfYcOfTOoddqU4=";
> +  };
> +
> +  checkInputs = with python3.pkgs; [ pytestCheckHook typing-extensions ];
> +
> +  disabledTestPaths = [
> +    "tests/test_future_typing.py"

Best to post the full traceback in these cases. Sadly I'm not sure why exactly this fails.
```
_________________ ERROR collecting tests/test_future_typing.py _________________
/nix/store/78rb1l2mwsbj310ypjv1sl6p4nswz7hg-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/python.py:578: in _importtestmodule
    mod = import_path(self.fspath, mode=importmode)
/nix/store/78rb1l2mwsbj310ypjv1sl6p4nswz7hg-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/pathlib.py:524: in import_path
    importlib.import_module(module_name)
/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
<frozen importlib._bootstrap>:1030: in _gcd_import
    ???
<frozen importlib._bootstrap>:1007: in _find_and_load
    ???
<frozen importlib._bootstrap>:986: in _find_and_load_unlocked
    ???
<frozen importlib._bootstrap>:680: in _load_unlocked
    ???
/nix/store/78rb1l2mwsbj310ypjv1sl6p4nswz7hg-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/assertion/rewrite.py:161: in exec_module
    source_stat, co = _rewrite_test(fn, self.config)
/nix/store/78rb1l2mwsbj310ypjv1sl6p4nswz7hg-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/assertion/rewrite.py:354: in _rewrite_test
    tree = ast.parse(source, filename=fn_)
/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/ast.py:50: in parse
    return compile(source, filename, mode, flags,
E     File "/build/source/tests/test_future_typing.py", line 0
E   SyntaxError: unknown encoding: future_typing
=========================== short test summary info ============================
ERROR tests/test_future_typing.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.32s ===============================
builder for '/nix/store/xa48ygrhwwi4mbp4sapy8glr9ax4nbya-python3.9-future-typing-0
```

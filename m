From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Thu, 16 Feb 2023 22:06:58 +0000
Message-ID: <215229.c1433780742@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1433780742
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.dalle-mini` fails due to an unrelated error in the test suite of dependency `python310Packages.wandb`.
```bash
$ nix build nixpkgs/master#python310Packages.dalle-mini --cores 1 -j 1 -L
...
python3.10-wandb> Executing pytestCheckPhase
python3.10-wandb> ============================= test session starts ==============================
python3.10-wandb> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0 -- /nix/store/0pyymzxf7n0fzpaqnvwv92ab72v3jq8d-python3-3.10.9/bin/python3.10
python3.10-wandb> cachedir: .pytest_cache
python3.10-wandb> rootdir: /tmp/nix-shell.mYjVYj/nix-build-python3.10-wandb-0.13.9.drv-0/source, configfile: pytest.ini, testpaths: tests
python3.10-wandb> plugins: mock-3.10.0, xdist-3.1.0
python3.10-wandb> [gw0] linux Python 3.10.9 cwd: /tmp/nix-shell.mYjVYj/nix-build-python3.10-wandb-0.13.9.drv-0/source
python3.10-wandb> [gw0] Python 3.10.9 (main, Dec  6 2022, 18:44:57) [GCC 12.2.0]
python3.10-wandb> gw0 [0]0 items / 1 error                                                   
python3.10-wandb> scheduling tests via LoadScheduling
python3.10-wandb> ==================================== ERRORS ====================================
python3.10-wandb> ________________________ ERROR collecting test session _________________________
python3.10-wandb> /nix/store/0pyymzxf7n0fzpaqnvwv92ab72v3jq8d-python3-3.10.9/lib/python3.10/importlib/__init__.py:126: in import_module
python3.10-wandb>     return _bootstrap._gcd_import(name[level:], package, level)
python3.10-wandb> <frozen importlib._bootstrap>:1050: in _gcd_import
python3.10-wandb>     ???
python3.10-wandb> <frozen importlib._bootstrap>:1027: in _find_and_load
python3.10-wandb>     ???
python3.10-wandb> <frozen importlib._bootstrap>:1006: in _find_and_load_unlocked
python3.10-wandb>     ???
python3.10-wandb> <frozen importlib._bootstrap>:688: in _load_unlocked
python3.10-wandb>     ???
python3.10-wandb> /nix/store/c5qvrk78x6ak9fmlzz5pmfvnhf0lj2g7-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/assertion/rewrite.py:168: in exec_module
python3.10-wandb>     exec(co, module.__dict__)
python3.10-wandb> tests/unit_tests_old/conftest.py:42: in <module>
python3.10-wandb>     from . import utils
python3.10-wandb> tests/unit_tests_old/utils/__init__.py:1: in <module>
python3.10-wandb>     from .dummy_data import (
python3.10-wandb> tests/unit_tests_old/utils/dummy_data.py:6: in <module>
python3.10-wandb>     from bokeh.plotting import figure
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/plotting/__init__.py:73: in <module>
python3.10-wandb>     from ..io import curdoc; curdoc
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/io/__init__.py:24: in <module>
python3.10-wandb>     from .doc import curdoc
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/io/doc.py:29: in <module>
python3.10-wandb>     from .state import curstate
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/io/state.py:54: in <module>
python3.10-wandb>     from ..resources import Resources, ResourcesMode
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/resources.py:761: in <module>
python3.10-wandb>     CDN = Resources(mode="cdn")
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/resources.py:324: in __init__
python3.10-wandb>     cdn = self._cdn_urls()
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/resources.py:386: in _cdn_urls
python3.10-wandb>     return _get_cdn_urls(self.version, self.minified, self.legacy)
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/resources.py:719: in _get_cdn_urls
python3.10-wandb>     sri_hashes = get_sri_hashes_for_version(version)
python3.10-wandb> /nix/store/6rb2kq8an8w7pw9h34rn2sizniba1h14-python3.10-bokeh-2.4.3/lib/python3.10/site-packages/bokeh/resources.py:177: in get_sri_hashes_for_version
python3.10-wandb>     return hashes[version]
python3.10-wandb> E   KeyError: '3.0.3'
python3.10-wandb> =============================== warnings summary ===============================
python3.10-wandb> ../../../../nix/store/c5qvrk78x6ak9fmlzz5pmfvnhf0lj2g7-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/config/__init__.py:1294
python3.10-wandb> ../../../../nix/store/c5qvrk78x6ak9fmlzz5pmfvnhf0lj2g7-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/config/__init__.py:1294
python3.10-wandb>   /nix/store/c5qvrk78x6ak9fmlzz5pmfvnhf0lj2g7-python3.10-pytest-7.2.0/lib/python3.10/site-packages/_pytest/config/__init__.py:1294: PytestConfigWarning: Unknown config option: timeout
python3.10-wandb>     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
python3.10-wandb> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.10-wandb> =========================== short test summary info ============================
python3.10-wandb> ERROR  - KeyError: '3.0.3'
python3.10-wandb> ========================= 2 warnings, 1 error in 1.69s =========================
python3.10-wandb> /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/wyh6d3gs0i9j31vh0f7z3gl0xmzhyskz-python3.10-wandb-0.13.9.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/9479h2j1lw46mrs1pnlajlr90rf3801v-python3.10-dalle-mini-0.1.1.drv' failed to build
```

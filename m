From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pygments: 2.11.2 -> 2.12.0
Date: Sat, 07 May 2022 06:07:55 +0000
Message-ID: <171573.c1120143166@nixpkgs.nixlore.dev>
In-Reply-To: <171573@nixpkgs.nixlore.dev>
References: <171573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171573#issuecomment-1120143166
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says bd9f3ec6644117d80fefe2790bb12ee757ca54c6 `python310Packages.pygments: 2.11.2 -> 2.12.0` broke `python39Packages.rich`'s tests in `staging`:

```
$ nix build -L -f. python39Packages.rich
...
python3.9-rich> =================================== FAILURES ===================================
python3.9-rich> ___________________________ test_guess_lexer_yaml_j2 ___________________________
python3.9-rich>     def test_guess_lexer_yaml_j2():
python3.9-rich>         # https://github.com/Textualize/rich/issues/2018
python3.9-rich>         code = """\
python3.9-rich>     foobar:
python3.9-rich>         something: {{ raiser() }}
python3.9-rich>         else: {{ 5 + 5 }}
python3.9-rich>         """
python3.9-rich> >       assert Traceback._guess_lexer("test.yaml.j2", code) == "text"
python3.9-rich> E       AssertionError: assert 'YAML+Jinja' == 'text'
python3.9-rich> E         - text
python3.9-rich> E         + YAML+Jinja
python3.9-rich> tests/test_traceback.py:280: AssertionError
python3.9-rich> =============================== warnings summary ===============================
python3.9-rich> tests/test_markup.py:147
python3.9-rich>   /build/source/tests/test_markup.py:147: DeprecationWarning: invalid escape sequence \[
python3.9-rich>     result = str(render("[dim white]\[url=[/]"))
python3.9-rich> tests/test_traceback.py:52
python3.9-rich>   /build/source/tests/test_traceback.py:52: DeprecationWarning: invalid escape sequence \.
python3.9-rich>     "^│ .+rich/tests/test_traceback\.py:",
python3.9-rich> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.9-rich> =========================== short test summary info ============================
python3.9-rich> FAILED tests/test_traceback.py::test_guess_lexer_yaml_j2 - AssertionError: as...
python3.9-rich> ============ 1 failed, 648 passed, 21 skipped, 2 warnings in 4.34s =============
```

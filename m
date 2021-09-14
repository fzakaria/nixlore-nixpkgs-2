From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Tue, 14 Sep 2021 00:34:42 +0000
Message-ID: <137662.c918695680@nixpkgs.nixlore.dev>
In-Reply-To: <137662@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#issuecomment-918695680
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Point still stands - upstream seem to invoke their tests like:
> 
> ```
> DJANGO_SETTINGS_MODULE=tests.settings \
> 		python -m django test $${TEST_ARGS:-tests}
> ```
> 

@risicle thank you! i've changed that to

```
  DB_BACKEND = "sqlite3";
  DB_NAME = ":memory:";
  TEST_ARGS = "tests";

  checkInputs = [
    coverage
    flake8
    html5lib
    isort
    selenium
    tox
    black
    python
    sqlite
  ];
  checkPhase = ''
    runHook preCheck
    DJANGO_SETTINGS_MODULE=tests.settings \
      python -m django test ${TEST_ARGS}
    runHook postCheck
  '';
```

and the tests now went ok. (i tried `\$\$\{TEST_ARGS:-tests}` and variants but was getting some errors, so i just set `${TEST_ARGS}` as `tests`)

```
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dqlpn10slqkqyq5jxd6zfryy3w4fikvk-python3.9-django-debug-toolbar-3.2.2
strip is /nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dqlpn10slqkqyq5jxd6zfryy3w4fikvk-python3.9-django-debug-toolbar-3.2.2/lib
patching script interpreter paths in /nix/store/dqlpn10slqkqyq5jxd6zfryy3w4fikvk-python3.9-django-debug-toolbar-3.2.2
checking for references to /build/ in /nix/store/dqlpn10slqkqyq5jxd6zfryy3w4fikvk-python3.9-django-debug-toolbar-3.2.2...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
Creating test database for alias 'default'...
System check identified no issues (0 silenced).
...............................................ss....s.....s.s...............................s......................sssssss...
----------------------------------------------------------------------
Ran 126 tests in 2.562s

OK (skipped=13)
Destroying test database for alias 'default'...
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
```

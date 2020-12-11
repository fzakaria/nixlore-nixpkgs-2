From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veusz: init at 3.3.1
Date: Fri, 11 Dec 2020 05:56:32 +0000
Message-ID: <93897.c742988594@nixpkgs.nixlore.dev>
In-Reply-To: <93897@nixpkgs.nixlore.dev>
References: <93897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93897#issuecomment-742988594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on linux:
```
these derivations will be built:
  /nix/store/yqhqq712n4jkzp1n6r6w4clxh4mhwqin-python3.8-astropy-4.2.drv
  /nix/store/xx1zamvhzni1k25j8ydmigy2nhbxav8p-veusz-3.3.drv
building '/nix/store/yqhqq712n4jkzp1n6r6w4clxh4mhwqin-python3.8-astropy-4.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
unpacking sources
unpacking source archive /nix/store/97p1snwyary26glch3i0i9mkd0m4p7vp-astropy-4.2.tar.gz
source root is astropy-4.2
setting SOURCE_DATE_EPOCH to timestamp 1606289346 of file astropy-4.2/setup.cfg
patching sources
substituteStream(): WARNING: pattern 'auto_use = True' doesn't match anything in file 'setup.cfg'
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 67, in <module>
    from extension_helpers import get_extensions  # noqa
ModuleNotFoundError: No module named 'extension_helpers'
builder for '/nix/store/yqhqq712n4jkzp1n6r6w4clxh4mhwqin-python3.8-astropy-4.2.drv' failed with exit code 1
cannot build derivation '/nix/store/xx1zamvhzni1k25j8ydmigy2nhbxav8p-veusz-3.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xx1zamvhzni1k25j8ydmigy2nhbxav8p-veusz-3.3.drv' failed
```

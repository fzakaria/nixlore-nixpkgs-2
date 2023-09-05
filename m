From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Tue, 05 Sep 2023 17:01:08 +0000
Message-ID: <243288.c1706984493@nixpkgs.nixlore.dev>
In-Reply-To: <243288@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#issuecomment-1706984493
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into an error building with python312, but I don't think that should hold this up. Building with python310, and python311 works fine.

python312 error
```
Building setuptools wheel...
/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/setuptools /private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0
ERROR: Exception:
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/cli/base_command.py", line 160, in exc_logging_wrapper
    status = run_func(*args)
             ^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/cli/req_command.py", line 247, in wrapper
    return func(self, options, args)
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/commands/install.py", line 345, in run
    session = self.get_default_session(options)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/cli/req_command.py", line 98, in get_default_session
    self._session = self.enter_context(self._build_session(options))
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/cli/req_command.py", line 125, in _build_session
    session = PipSession(
              ^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/network/session.py", line 343, in __init__
    self.headers["User-Agent"] = user_agent()
                                 ^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/network/session.py", line 175, in user_agent
    setuptools_dist = get_default_environment().get_distribution("setuptools")
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 188, in get_distribution
    return next(matches, None)
           ^^^^^^^^^^^^^^^^^^^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 183, in <genexpr>
    matches = (
              ^
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/base.py", line 612, in iter_all_distributions
    for dist in self._iter_distributions():
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 176, in _iter_distributions
    for dist in finder.find_eggs(location):
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 144, in find_eggs
    yield from self._find_eggs_in_dir(location)
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 111, in _find_eggs_in_dir
    from pip._vendor.pkg_resources import find_distributions
  File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_vendor/pkg_resources/__init__.py", line 2164, in <module>
    register_finder(pkgutil.ImpImporter, find_on_path)
                    ^^^^^^^^^^^^^^^^^^^
AttributeError: module 'pkgutil' has no attribute 'ImpImporter'. Did you mean: 'zipimporter'?

nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'error: builder for '/nix/store/nrz69savf1nysqz6skrmp2hwsab5zc2q-python3.12-bootstrapped-pip-23.0.1.drv' failed with exit code 2;
       last 10 log lines:
       >     for dist in finder.find_eggs(location):
       >   File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 144, in find_eggs
       >     yield from self._find_eggs_in_dir(location)
       >   File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_internal/metadata/importlib/_envs.py", line 111, in _find_eggs_in_dir
       >     from pip._vendor.pkg_resources import find_distributions
       >   File "/private/tmp/nix-build-python3.12-bootstrapped-pip-23.0.1.drv-0/pip/src/pip/_vendor/pkg_resources/__init__.py", line 2164, in <module>
       >     register_finder(pkgutil.ImpImporter, find_on_path)
       >                     ^^^^^^^^^^^^^^^^^^^
       > AttributeError: module 'pkgutil' has no attribute 'ImpImporter'. Did you mean: 'zipimporter'?
       >
```

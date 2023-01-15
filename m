From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.notebook` build failure on x86_64-linux as of `2da37482`
Date: Sun, 15 Jan 2023 04:22:36 +0000
Message-ID: <210793.c1383052361@nixpkgs.nixlore.dev>
In-Reply-To: <210793@nixpkgs.nixlore.dev>
References: <210793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210793#issuecomment-1383052361
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact source of this failure isn't entirely clear, but it's def coming from the latest staging merge. And it looks like it has something to do with `notebook-shim` not building:
```
❯ nix-build -A python3Packages.notebook-shim
this derivation will be built:
  /nix/store/6lkml1a93fqbkhijdzb64rravxgq27ri-python3.10-notebook-shim-0.2.2.drv
building '/nix/store/6lkml1a93fqbkhijdzb64rravxgq27ri-python3.10-notebook-shim-0.2.2.drv'...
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
Sourcing python-catch-conflicts-hook.sh
unpacking sources
unpacking source archive /nix/store/jqd00g74yyphq2dac7zvhfbfh7sy372h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/pyproject.toml
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/tokenize.py", line 394, in open
    buffer = _builtin_open(filename, 'rb')
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
/nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/6lkml1a93fqbkhijdzb64rravxgq27ri-python3.10-notebook-shim-0.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/tokenize.py", line 394, in open
       >     buffer = _builtin_open(filename, 'rb')
       > FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/6lkml1a93fqbkhijdzb64rravxgq27ri-python3.10-notebook-shim-0.2.2.drv'.
```
@mweinelt Do you have any idea what might be causing this? (Not implying it's your fault, I just know that you're closely involved in the staging process.)

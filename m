From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildbot-full broken, blocking git VM test
Date: Wed, 01 Sep 2021 12:54:57 +0000
Message-ID: <136378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136378
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot run the git tests because `buildbot-full` is broken.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A buildbot-full -A git.tests`

### Expected behavior
The build should work, the git tests should run and pass

### Additional context
```
λ nix-build -A buildbot-full --show-trace
this derivation will be built:
  /nix/store/hjr686r0ij6cxim2rqiw3nlc70g5n6ap-python3.9-python3.9-buildbot-3.3.0-with-plugins.drv
building '/nix/store/hjr686r0ij6cxim2rqiw3nlc70g5n6ap-python3.9-python3.9-buildbot-3.3.0-with-plugins.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/tokenize.py", line 392, in open
    buffer = _builtin_open(filename, 'rb')
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
error: builder for '/nix/store/hjr686r0ij6cxim2rqiw3nlc70g5n6ap-python3.9-python3.9-buildbot-3.3.0-with-plugins.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > no configure script, doing nothing
       > building
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/build/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "/nix/store/1g54cwl6m78rgrqsnn1pp29dbvldpvsd-python3-3.9.6/lib/python3.9/tokenize.py", line 392, in open
       >     buffer = _builtin_open(filename, 'rb')
       > FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
       For full logs, run 'nix log /nix/store/hjr686r0ij6cxim2rqiw3nlc70g5n6ap-python3.9-python3.9-buildbot-3.3.0-with-plugins.drv'.
```
### Notify maintainers
@lopsided98 @ryansydnor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.11pre306790.0dde1033180"`
 - channels(nequi): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136378

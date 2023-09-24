From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.16.0 -> 0.17.4
Date: Sun, 24 Sep 2023 17:07:23 +0000
Message-ID: <256717.c1732621806@nixpkgs.nixlore.dev>
In-Reply-To: <256717@nixpkgs.nixlore.dev>
References: <256717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256717#issuecomment-1732621806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried disabling jax tests:
```
# those tests take ages and are brittle, but tensorflow is actually used in tts        
jax = super.jax.overridePythonAttrs (old: {                                            
  doCheck = false;                                                                     
});                                                                                    
```
```
shrinking RPATHs of ELF executables and libraries in /nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16
checking for references to /build/ in /nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16...
patching script interpreter paths in /nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16
stripping (with command strip and flags -S -p) in  /nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/c8rcv8377a9g57iglvbp80jihpdg199w-python3.10-jax-0.4.16-dist
checking for references to /build/ in /nix/store/c8rcv8377a9g57iglvbp80jihpdg199w-python3.10-jax-0.4.16-dist...
patching script interpreter paths in /nix/store/c8rcv8377a9g57iglvbp80jihpdg199w-python3.10-jax-0.4.16-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: jax
Traceback (most recent call last):
  File "/nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/lib/__init__.py", line 25, in <module>
    import jaxlib as jaxlib
ModuleNotFoundError: No module named 'jaxlib'

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/__init__.py", line 39, in <module>
    from jax import config as _config_module
  File "/nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/config.py", line 17, in <module>
    from jax._src.config import config  # noqa: F401
  File "/nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/config.py", line 27, in <module>
    from jax._src import lib
  File "/nix/store/df9cz8myzfqn0hk8b03nvfh9662x3shf-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/lib/__init__.py", line 27, in <module>
    raise ModuleNotFoundError(
ModuleNotFoundError: jax requires jaxlib to be installed. See https://github.com/google/jax#installation for installation instructions.
```

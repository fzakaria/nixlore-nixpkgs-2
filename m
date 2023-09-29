From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jax requires jaxlib at runtime
Date: Fri, 29 Sep 2023 19:21:25 +0000
Message-ID: <258089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258089
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When disabling the `checkPhase` on jax, the import check fails because it cannot import `jaxlib`, which reveals it to be a runtime dependency.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `doCheck = false`, so the `pythonImportsCheck` has no access to the `nativeCheckInputs`
2. Build jax and notice how it fails during `pythonImportsCheck`

### Expected behavior
Jaxlib should be propagated, if it gets imported at `jax/_src/lib/__init__.py`.

### Error log
```python3
jax> Check whether the following modules can be imported: jax
jax> Traceback (most recent call last):
jax>   File "/nix/store/vy0df04fz29psjg9nwl265mnjb248jyk-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/lib/__init__.py", line 25, in <module>
jax>     import jaxlib as jaxlib
jax> ModuleNotFoundError: No module named 'jaxlib'
jax> 
jax> The above exception was the direct cause of the following exception:
jax> 
jax> Traceback (most recent call last):
jax>   File "<string>", line 1, in <module>
jax>   File "<string>", line 1, in <lambda>
jax>   File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/importlib/__init__.py", line 126, in import_module
jax>     return _bootstrap._gcd_import(name[level:], package, level)
jax>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
jax>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
jax>   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
jax>   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
jax>   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
jax>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
jax>   File "/nix/store/vy0df04fz29psjg9nwl265mnjb248jyk-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/__init__.py", line 39, in <module>
jax>     from jax import config as _config_module
jax>   File "/nix/store/vy0df04fz29psjg9nwl265mnjb248jyk-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/config.py", line 17, in <module>
jax>     from jax._src.config import config  # noqa: F401
jax>   File "/nix/store/vy0df04fz29psjg9nwl265mnjb248jyk-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/config.py", line 27, in <module>
jax>     from jax._src import lib
jax>   File "/nix/store/vy0df04fz29psjg9nwl265mnjb248jyk-python3.10-jax-0.4.16/lib/python3.10/site-packages/jax/_src/lib/__init__.py", line 27, in <module>
jax>     raise ModuleNotFoundError(
jax> ModuleNotFoundError: jax requires jaxlib to be installed. See https://github.com/google/jax#installation for installation instructions.
```
### Notify maintainers
@samuela

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.11 (Tapir), 23.11.20230922.e35dcc0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258089

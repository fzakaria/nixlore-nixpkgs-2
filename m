From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonImportsCheck fails to detect missing runtime setuptools dependency
Date: Sat, 07 Aug 2021 17:24:21 +0000
Message-ID: <133032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133032
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If a Python package import setuptools at runtime and setuptools is not provided in `propagatedBuildInputs`, the package will of course fail at runtime unless `setuptools` is otherwise propagated.  We expect `pythonImportsCheck` to detect this, but it does not, presumably because setuptools is available as part of the build environment in which the imports check is run.

For instance, see [this thread](https://github.com/NixOS/nixpkgs/pull/132919#discussion_r684530109) as part of #132919.

### Steps To Reproduce

On a branch on which #132919 has not been applied, observe the following behaviour regardless of whether `pythonImportsCheck = [ "envisage.api" ];` is added to the `python3Packages.envisage` expression (in particular note that building the package succeeds in both cases):
```
$ nix-shell -p 'python3.withPackages (ps: with ps; [ envisage ])' --command 'python3 -c "import envisage.api"'
 ...
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/vn0jw817b278ycjq8vy53bnvcv7cqhq5-python3-3.9.6-env/lib/python3.9/site-packages/envisage/api.py", line 71, in <module>
    from .egg_plugin_manager import EggPluginManager
  File "/nix/store/vn0jw817b278ycjq8vy53bnvcv7cqhq5-python3-3.9.6-env/lib/python3.9/site-packages/envisage/egg_plugin_manager.py", line 18, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133032

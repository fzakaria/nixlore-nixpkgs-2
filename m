From: "padhia" <padhia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snowsql-connector-python needs setuptools dependecy
Date: Sun, 05 Jun 2022 19:22:19 +0000
Message-ID: <176451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176451
X-GitHub-Login: padhia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
snowsql-connector-python needs setuptools python package dependency

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p python3Packages.snowflake-connector-python --run "python -m snowflake.connector"

### Expected behavior
python interpreter imports package without any errors

### Screenshots
```
❯ nix-shell -p python3Packages.snowflake-connector-python --run "python -m snowflake.connector"                                                                     took 5s
Traceback (most recent call last):
  File "/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/python3.9/runpy.py", line 188, in _run_module_as_main
    mod_name, mod_spec, code = _get_module_details(mod_name, _Error)
  File "/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/python3.9/runpy.py", line 147, in _get_module_details
    return _get_module_details(pkg_main_name, error)
  File "/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/lib/python3.9/runpy.py", line 111, in _get_module_details
    __import__(pkg_name)
  File "/nix/store/dakwhjcb8h99ayn8h78dnqh8d9rb72ls-python3.9-snowflake-connector-python-2.7.7/lib/python3.9/site-packages/snowflake/connector/__init__.py", line 16, in <module>
    from .connection import SnowflakeConnection
  File "/nix/store/dakwhjcb8h99ayn8h78dnqh8d9rb72ls-python3.9-snowflake-connector-python-2.7.7/lib/python3.9/site-packages/snowflake/connector/connection.py", line 25, in <module>
    from .auth import Auth
  File "/nix/store/dakwhjcb8h99ayn8h78dnqh8d9rb72ls-python3.9-snowflake-connector-python-2.7.7/lib/python3.9/site-packages/snowflake/connector/auth.py", line 64, in <module>
    from .options import installed_keyring, keyring
  File "/nix/store/dakwhjcb8h99ayn8h78dnqh8d9rb72ls-python3.9-snowflake-connector-python-2.7.7/lib/python3.9/site-packages/snowflake/connector/options.py", line 13, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
### Additional context
snowflake-connector-python [setup.cfg](https://github.com/snowflakedb/snowflake-connector-python/blob/2d78cb0f397af24cc118c8942c83a852441be6cd/setup.cfg#L57) shows `setuptools` as a dependency

### Notify maintainers

@fabaff @r-ryantm
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/a4bq3vxl89plwbz8qn8k3h3sg1wfg8ys-nix-info
copying path '/nix/store/a4bq3vxl89plwbz8qn8k3h3sg1wfg8ys-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220530.f1c1676`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176451

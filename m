From: "donkahuna" <donkahuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.fastapi is broken
Date: Wed, 16 Feb 2022 14:28:41 +0000
Message-ID: <160333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160333
X-GitHub-Login: donkahuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `python38Packages.fastapi` is buggy

### Steps To Reproduce
```bash
nix-shell -p python38Packages.fastapi
collected 9 items / 1 error / 8 selected                                       

==================================== ERRORS ====================================
______________ ERROR collecting tests/test_connection_options.py _______________
ImportError while importing test module '/build/source/tests/test_connection_options.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/importlib/__init__.py:127: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_connection_options.py:5: in <module>
    from databases.backends.mysql import MySQLBackend
/nix/store/kcig4ag7icxb0pcgyg3ha4x1s9s4634l-python3.8-databases-0.2.6/lib/python3.8/site-packages/databases/backends/mysql.py:6: in <module>
    import aiomysql
/nix/store/mfds7xfgl0n3fnbk4l9z4g26qc2laif8-python3.8-aiomysql-0.0.21/lib/python3.8/site-packages/aiomysql/__init__.py:32: in <module>
    from .connection import Connection, connect
/nix/store/mfds7xfgl0n3fnbk4l9z4g26qc2laif8-python3.8-aiomysql-0.0.21/lib/python3.8/site-packages/aiomysql/connection.py:19: in <module>
    from pymysql.util import byte2int, int2byte
E   ModuleNotFoundError: No module named 'pymysql.util'
=========================== short test summary info ============================
ERROR tests/test_connection_options.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!

### Expected behavior
A nix-shell with python3 and the `FastApi` package


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0-28-generic, Ubuntu, 20.04.2 LTS (Focal Fossa)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixpkgs-21.05pre287046.48023b598fc"`
 - channels(kahuna): `"nixos-22.05pre343321.78cd22c1b86"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160333

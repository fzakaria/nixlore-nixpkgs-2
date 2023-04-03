From: "lelit" <lelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect propagatedBuildInputs in python3.pkgs.psycopg, for Python > 3.10
Date: Mon, 03 Apr 2023 16:21:48 +0000
Message-ID: <224492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224492
X-GitHub-Login: lelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The derivation for Python 3.x `psycopg` injects the dependency on `typing-extensions` [only for Python < 3.11](https://github.com/NixOS/nixpkgs/blame/master/pkgs/development/python-modules/psycopg/default.nix#L151).
In [this psycopg commit](https://github.com/psycopg/psycopg/commit/a1e12bfbde655a7001172abd8fd0f0396e4afd63) the dependency has been made unconditional, for any Python version.

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a `shell.nix` containing the following:
    ```nix
    { pkgs ? import <nixpkgs> {} }:

    with pkgs;

    let
      pyEnv = python311.withPackages (ps: [
        ps.psycopg
      ]);
    in mkShell {
      packages = [
        pyEnv
      ];
      shellHook = ''
      python -c "import psycopg; print('OK')"
      '';
    }
    ```
2. execute `nix-shell`

### Expected behavior
The above should enter into a shell and print `OK` on the standard output, without raising any error.

Instead, you get the following output:
```console
$ nix-shell
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/3w6d3w5dlp5zpqcf6q39p3qjv7x47gvs-python3-3.11.2-env/lib/python3.11/site-packages/psycopg/__init__.py", line 9, in <module>
    from . import pq  # noqa: F401 import early to stabilize side effects
    ^^^^^^^^^^^^^^^^
  File "/nix/store/3w6d3w5dlp5zpqcf6q39p3qjv7x47gvs-python3-3.11.2-env/lib/python3.11/site-packages/psycopg/pq/__init__.py", line 16, in <module>
    from . import abc
  File "/nix/store/3w6d3w5dlp5zpqcf6q39p3qjv7x47gvs-python3-3.11.2-env/lib/python3.11/site-packages/psycopg/pq/abc.py", line 9, in <module>
    from typing_extensions import TypeAlias
ModuleNotFoundError: No module named 'typing_extensions'
```
### Additional context
Using Python 3.10 produce the expected behaviour, as can be seen using the following `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  pyEnv = python310.withPackages (ps: [
    ps.psycopg
  ]);
in mkShell {
  packages = [
    pyEnv
  ];
  shellHook = ''
  python -c "import psycopg; print('OK')"
  '';
}
```
```console
$ nix-shell
OK
```
### Notify maintainers
@mweinelt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230330.e3652e0`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixos, nixos-hardware"`
 - channels(lele): `""`
 - nixpkgs: `/nix/store/r6ans56gpj7d0p740rnfsr3fipk4iq8y-fb5ci6653i73gr10by36bxg2f5v69lwf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224492

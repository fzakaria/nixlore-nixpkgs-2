From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] duckdb: 0.8.1 -> 0.9.0
Date: Tue, 26 Sep 2023 14:39:46 +0000
Message-ID: <257452.c1735683116@nixpkgs.nixlore.dev>
In-Reply-To: <257452@nixpkgs.nixlore.dev>
References: <257452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257452#issuecomment-1735683116
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also python3.11-duckdb-0.9.0 failing locally:
```
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
/nix/store/q2zpnf017gccs9w9mb0ikdqhkf0k5v82-catch_conflicts.py:1: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: duckdb
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
ImportError while loading conftest '/private/tmp/nix-build-python3.11-duckdb-0.9.0.drv-0/source/tools/pythonpkg/tests/conftest.py'.
tests/conftest.py:6: in <module>
    import duckdb
duckdb/__init__.py:4: in <module>
    import duckdb.functional as functional
duckdb/functional/__init__.py:1: in <module>
    from duckdb.duckdb.functional import (
E   ModuleNotFoundError: No module named 'duckdb.duckdb'
/nix/store/x3s84jwqal1gqhc5w7qx291fm5vqqjxh-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
```
`nix-review` summary is:
```
10 packages failed to build:
mycli python310Packages.duckdb python310Packages.duckdb-engine python310Packages.ibis-framework python310Packages.sqlglot python311Packages.duckdb python311Packages.duckdb-engine python311Packages.ibis-framework python311Packages.sqlglot sbclPackages.duckdb
```

From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mycli: fix build with sqlparse 0.4.x
Date: Tue, 08 Dec 2020 08:55:28 +0000
Message-ID: <106334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106334
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mycli did not build anymore (https://nix-cache.s3.amazonaws.com/log/p6izraw64rxqgak4zx6vcrmv0wcrf6cv-mycli-1.22.2.drv):
```
ERROR: Could not find a version that satisfies the requirement sqlparse<0.4.0,>=0.3.0 (from mycli)
ERROR: No matching distribution found for sqlparse<0.4.0,>=0.3.0
```
and then the following is fixed by https://github.com/dbcli/mycli/commit/17f093d7b70ab2d9f3c6eababa041bf76f029aac
```
ImportError while loading conftest '/build/mycli-1.22.2/test/conftest.py'.
test/conftest.py:2: in <module>
    from .utils import (HOST, USER, PASSWORD, PORT, CHARSET, create_db,
test/utils.py:10: in <module>
    from mycli.main import special
mycli/main.py:42: in <module>
    from .sqlcompleter import SQLCompleter
mycli/sqlcompleter.py:7: in <module>
    from .packages.completion_engine import suggest_type
mycli/packages/completion_engine.py:5: in <module>
    from sqlparse.compat import text_type
E   ModuleNotFoundError: No module named 'sqlparse.compat'
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106334
base-commit: 43fbe068192b740b291587f4783c1fe4d6c2ca8f

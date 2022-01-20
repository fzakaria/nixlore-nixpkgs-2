From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-compose breaks poetry2nix's interpreter
Date: Thu, 20 Jan 2022 09:48:58 +0000
Message-ID: <155835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155835
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If I add `docker-compose` to my `buildInputs` I can no longer import my Python package.

### Steps To Reproduce

A Minimal Runnable Example is available on https://github.com/teamniteo/big-sur-poetry-test/tree/ebdf1764f3e34d8990be15b62842172d3df98e23. But basically:
```bash
# Enter nix-shell
$ nix-shell

# Try to import `trivial` package
[nix-shell:~/work/big-sur-poetry-test]$ python -m trivial
/nix/store/hpwbhg5pm8kxd93ar1dva1ixqhbz09n9-python3-3.9.6-env/bin/python3.9: No module named trivial
```
### Expected behavior

Importing works fine.
```bash
# Enter nix-shell
$ nix-shell

# Try to import `trivial` package
[nix-shell:~/work/big-sur-poetry-test]$ python -m trivial
Original
```
### Additional context

This issue was first reported in https://github.com/nix-community/poetry2nix/issues/523 but it seems the problem is not poetry2nix, but rather an unfortunate side effect of how nixpkgs python infra propagates its dependencies.

@adisbladis suggested on Matrix that a possible solution would be to change buildPythonApplication to not propagate python deps

### Notify maintainers

@Frostman, @fabaff, @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155835

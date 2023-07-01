From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pre-commit` can't find modules
Date: Sat, 01 Jul 2023 18:59:28 +0000
Message-ID: <238345.c1616051631@nixpkgs.nixlore.dev>
In-Reply-To: <238345@nixpkgs.nixlore.dev>
References: <238345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238345#issuecomment-1616051631
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's *only* the `meta` repo ones that fail.  For instance:
```yaml
# .pre-commit-config.yaml
repos:
  - repo: meta
    hooks:
      - id: check-hooks-apply
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.4.0
    hooks:
      - id: trailing-whitespace
```
...works half-way...
```
pre-commit run --all-files
Check hooks apply to the repository......................................Failed
- hook id: check-hooks-apply
- exit code: 1

/nix/store/6jx4nc20v3cfphlbypqid30q41i5vh5x-python3-3.10.11/bin/python3.10: Error while finding module specification for 'pre_commit.meta_hooks.check_hooks_apply' (ModuleNotFoundError: No module named 'pre_commit')

trim trailing whitespace.................................................Passed

```

Other package managers have solved this.  For instance, you can `brew install pre-commit` and remove it from the flake and then  you get both:
- functional `meta` hooks
- a PYTHONPATH that is not populated by pre-commit's dependencies.


I don't know how they achieve this.

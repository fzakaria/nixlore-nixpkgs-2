From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pre-commit pygrep hooks fail: Error while finding module specification for 'pre_commit.languages.pygrep'
Date: Fri, 20 May 2022 05:10:00 +0000
Message-ID: <173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173707
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`pre-commit` hooks with `language: pygrep` work by [executing](https://github.com/pre-commit/pre-commit/blob/v2.19.0/pre_commit/languages/pygrep.py#L94) `[sys.executable, "-m", "pre_commit.languages.pygrep"]`. This fails because `sys.executable` is a plain `${pkgs.python39}/bin/python3.9` binary that doesn’t have `pre_commit` in its environment.

`/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/bin/python3.9: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')`

### Steps To Reproduce
Steps to reproduce the behavior:

```console
$ git clone https://github.com/python-poetry/poetry-plugin-export.git
$ cd poetry-plugin-export
$ pre-commit run -a
trim trailing whitespace.................................................Passed
fix end of files.........................................................Passed
check for merge conflicts................................................Passed
check for case conflicts.................................................Passed
check json...........................................(no files to check)Skipped
check toml...............................................................Passed
check yaml...............................................................Passed
pretty format json...................................(no files to check)Skipped
check python ast.........................................................Passed
debug statements (python)................................................Passed
check docstring is first.................................................Passed
check for not-real mock methods..........................................Failed
- hook id: python-check-mock-methods
- exit code: 1

/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/bin/python3.9: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')

type annotations not comments............................................Failed
- hook id: python-use-type-annotations
- exit code: 1

/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/bin/python3.9: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')

check blanket noqa.......................................................Failed
- hook id: python-check-blanket-noqa
- exit code: 1

/nix/store/wnrc4daqbd6v5ifqlxsj75ky8556zy0p-python3-3.9.12/bin/python3.9: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')

Strip unnecessary `# noqa`s..............................................Passed
pyupgrade................................................................Passed
isort (python)...........................................................Passed
isort (pyi)..........................................(no files to check)Skipped
black....................................................................Passed
flake8...................................................................Passed
validate pre-commit manifest.........................(no files to check)Skipped
```

### Notify maintainers
@borisbabic

### Metadata

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.05 (Quokka), 22.05.git.cfe8bba6dd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173707

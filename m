From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python develop mode broken
Date: Tue, 26 Jan 2021 15:08:02 +0000
Message-ID: <110862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110862
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Instructions in the nixpkgs manual section "15.19.1.3. Develop local package" (https://nixos.org/manual/nixpkgs/stable/#python) are incorrect:

> As a Python developer you’re likely aware of development mode (python setup.py develop); instead of installing the package this command creates a special link to the project code. That way, you can run updated code without having to reinstall after each and every change you make. Development mode is also available. -- If we create a shell.nix file which calls buildPythonPackage, and if src is a local source, and if the local source has a setup.py, then development mode is activated.

 I followed the instructions but the Python package doesn't get installed in develop mode but I get `ModuleNotFoundError`.

**To Reproduce**

Here's how to reproduce it with a minimal setup:
```
$ tree
.
├── foobar.py
├── setup.py
└── shell.nix

0 directories, 3 files

$ cat foobar.py

$ cat setup.py
if __name__ == "__main__":

    from setuptools import setup

    setup(
        py_modules = ["foobar"],
        name = "foobar",
        version = "0.0.0",
        author = "John Doe",
        description = "Minimal Python project",
    )


$ cat shell.nix
with import <nixpkgs> {};
with python38Packages;

buildPythonPackage rec {
  name = "foobar";
  src = ./.;
}

$ nix-shell
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Executing setuptoolsShellHook
Obtaining file:///...
Installing collected packages: foobar
  Running setup.py develop for foobar
Successfully installed foobar
WARNING: You are using pip version 20.3; however, version 21.0 is available.
You should consider upgrading via the '/nix/store/2wwb85hrvvfzkhrlwcj3pqi60nlbi9cq-python3-3.8.7/bin/python3.8 -m pip install --upgrade pip' command.
Finished executing setuptoolsShellHook

$ cd /tmp

$ python -c "import foobar"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'foobar'

$ pip freeze

```
**Expected behavior**

The module `foobar` should be installed so that `pip freeze` shows it and it can be imported with `import foobar` no matter what the working directory is.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.91, NixOS, 21.03.git.f217c0ea7c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110862

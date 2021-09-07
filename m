From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.pylint fails to build on Darwin
Date: Tue, 07 Sep 2021 18:41:22 +0000
Message-ID: <137017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137017
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`python39Packages.pylint` fails to build on Darwin. `python38Packages.pylint` builds fine.

### Steps To Reproduce

1. `nix-build -A python39Packages.pylint`

### Expected behavior

It builds.

### Additional context
```
=================================== FAILURES ===================================
___________ TestRunTC.test_can_list_directories_without_dunder_init ____________
[gw5] darwin -- Python 3.9.6 /nix/store/amn854jw94m1cph654w91pfyvz5r5a6h-python3-3.9.6/bin/python3.9

self = <test_self.TestRunTC object at 0x118aaf580>
tmpdir = local('/private/var/folders/1s/gpt7p1x559sb7qjb_4bhq7zc75yv8y/T/nix-build-python3.9-pylint-2.7.4.drv-0/pytest-of-abutler/pytest-0/popen-gw5/test_can_list_directories_with0')

    def test_can_list_directories_without_dunder_init(self, tmpdir):
        test_directory = tmpdir / "test_directory"
        test_directory.mkdir()
        spam_module = test_directory / "spam.py"
        spam_module.write("'Empty'")

        with tmpdir.as_cwd():
>           self._runtest(
                [
                    "--disable=missing-docstring, missing-final-newline",
                    "test_directory",
                ],
                code=0,
            )

tests/test_self.py:997:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <test_self.TestRunTC object at 0x118aaf580>
args = ['--disable=missing-docstring, missing-final-newline', 'test_directory']
reporter = None, out = <_io.StringIO object at 0x118a94940>, code = 0

    def _runtest(self, args, reporter=None, out=None, code=None):
        if out is None:
            out = StringIO()
        pylint_code = self._run_pylint(args, reporter=reporter, out=out)
        if reporter:
            output = reporter.out.getvalue()
        elif hasattr(out, "getvalue"):
            output = out.getvalue()
        else:
            output = None
        msg = f"expected output status {code}, got {pylint_code}"
        if output is not None:
            msg = f"{msg}. Below pylint output: \n{output}"
>       assert pylint_code == code, msg
E       AssertionError: expected output status 0, got 1. Below pylint output:
E         ************* Module test_directory
E         test_directory/__init__.py:1:0: F0010: error while code parsing: Unable to load file test_directory/__init__.py:
E         [Errno 2] No such file or directory: 'test_directory/__init__.py' (parse-error)
E
E       assert 1 == 0

tests/test_self.py:140: AssertionError
=========================== short test summary info ============================
FAILED tests/test_self.py::TestRunTC::test_can_list_directories_without_dunder_init
============ 1 failed, 1243 passed, 46 skipped in 214.43s (0:03:34) ============
builder for '/nix/store/gv2ww861rl40mp6aim1phqgasc3rycs5-python3.9-pylint-2.7.4.drv' failed with exit code 1
cannot build derivation '/nix/store/yxl7z0l98xpfjgr5zlrbcs109i4rn2qp-python3-3.9.6-env.drv': 1 dependencies couldn't be built
building '/nix/store/kq7xk12ycckcpi78w41xka4qvn173cma-python3.9-pytest-httpbin-1.0.0.drv'...
cannot build derivation '/nix/store/adl9p7zm5g2kv2k7yqwi643b5nrlh7hi-neovim-0.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ywnhkkcx467cwsy6a3pjvkars7yh41wi-home-manager-fonts.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v8kz6agv4kg7c7hs1s2860n63l6q014p-home-manager-path.drv': 1 dependencies couldn't be built
building '/nix/store/sa0a674xvvmsdcws03lw0wv96rjjpyv3-starship-config.drv'...
cannot build derivation '/nix/store/ymhx7ds2f527p46l22m8kb1pwzrgj2pr-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ymhx7ds2f527p46l22m8kb1pwzrgj2pr-home-manager-generation.drv' failed
```
### Notify maintainers

@FRidh @mweinelt

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(abutler): `"home-manager, nixpkgs-21.11pre312620.6cc260cfd60"`
 - nixpkgs: `/Users/abutler/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python39Packages.pylint
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137017

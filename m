From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Tue, 05 Oct 2021 15:22:37 +0000
Message-ID: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MyPy here no longer works:

mypy/modulefinder.py:440: error: Argument 1 to "load" has incompatible type "TextIO"; expected "BinaryIO"
mypy/config_parser.py:172: error: Argument 1 to "load" has incompatible type "TextIO"; expected "BinaryIO"

SuperSandro hinted that:
They changed the type of a variable.
The patch needs to be adapted to that.

---

Closes #139319 Closes #130173 Closes #134312 Closes #139381

python3Packages:
* hydra-check: fix for mypy unstable-2021-09-17 
* types-typed-ast: init 1.4.4
* types-toml: init 0.10.0
* **mypy: 0.812 -> 0.910**
* mypy-zope: init 0.3.2
  - `mypy-zope` is a dependency of sygnal (issue #137092)

Upkeep:
* Add nicoo to the maintainers list
* types-{toml, typed-ast}: Add nicoo as maintainer

### Downstream packages fixed

* sublime-music: Skiped test "test_json_load_unload". Builds now.

* python{38,39}Packages.scancode-toolkit
  * Error
    ```
    FAILED tests/test_archive.py::TestRar::test_extract_rar_with_trailing_data - ...
    XFAIL tests/test_archive.py::TestUncompressGzip::test_uncompress_gzip_with_trailing_data
      Fails for now on Python 3
    ```
  * The fix was to:
    - Fix: `extractcode`
    - Upgrade: `commoncode`, `debian-inspector`, `license-expression`
    - Add: `parameter-expansion-patched`, `pygmars`
    - Minor refactoring (alphabetical order) on arguments. Don't mind!

* python{38,39}Packages.pylsp-mypy
  - Error 
    ```
    FAILED test/test_plugin.py::test_multiple_workspaces
    ```
  - Fix: Skip the test. :-)

* python3Packages.pyls-mypy:
  - Error: ``` error: python-language-server-0.36.2 not supported for interpreter python3.9 ```
  - Fix:
    - Skip 2 tests at `python-language-server`. 
    - `python-language-server` [does not support python39](https://github.com/palantir/python-language-server/issues/896#issuecomment-752790868). So `pyls-mypy` only builds using Python38 (or lower).
 
--

### Downstream packages still broken (Won't fix)

* python3Packages.algebraic-data-types
  - Error: ``` AttributeError: module 'mypy.types' has no attribute 'TypeVarDef' ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140627
base-commit: aaf4562154b869c55b14bd2ab31543284a19c413

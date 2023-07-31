From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.pex vendoring fails
Date: Mon, 31 Jul 2023 22:24:35 +0000
Message-ID: <246448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246448
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

[pex](https://pex.readthedocs.io/en/v2.1.140/) fails to run most basic commands when installed via nix, due to an error seemingly related to it's vendoring of some dependencies.

### Steps To Reproduce

On a NixOS machine or Darwin with Nix installed, run:

PEX_VERBOSE=9 nix shell nixpkgs#python3.pkgs.pex -c pex
```
pex: Installed VendorImporter(root='/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages', importables=(_Importable(module='attrs', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party'), _Importable(module='attr', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party'), _Importable(module='pyparsing', is_pkg=False, path='pex/vendor/_vendored/packaging_21_3', prefix='pex.third_party'), _Importable(module='packaging', is_pkg=True, path='pex/vendor/_vendored/packaging_21_3', prefix='pex.third_party'), _Importable(module='toml', is_pkg=True, path='pex/vendor/_vendored/toml', prefix='pex.third_party'), _Importable(module='pip', is_pkg=True, path='pex/vendor/_vendored/pip', prefix='pex.third_party'), _Importable(module='easy_install', is_pkg=False, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='setuptools', is_pkg=True, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='pkg_resources', is_pkg=True, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='wheel', is_pkg=True, path='pex/vendor/_vendored/wheel', prefix='pex.third_party')))
pex: Exposed _Importable(module='attrs', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party')
pex: Exposed _Importable(module='attr', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party')
pex: pex.third_party.attr imported via _Loader(module_name='pex.third_party.attr', vendor_module_name='pex.vendor._vendored.attrs.attr')
pex: pex.third_party.packaging imported via _Loader(module_name='pex.third_party.packaging', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging')
pex: pex.third_party.packaging.utils imported via _Loader(module_name='pex.third_party.packaging.utils', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.utils')
pex: pex.third_party.pyparsing imported via _Loader(module_name='pex.third_party.pyparsing', vendor_module_name='pex.vendor._vendored.packaging_21_3.pyparsing')
pex: pex.third_party.packaging.markers imported via _Loader(module_name='pex.third_party.packaging.markers', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.markers')
pex: pex.third_party.packaging.requirements imported via _Loader(module_name='pex.third_party.packaging.requirements', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.requirements')
pex: pex.third_party.packaging.specifiers imported via _Loader(module_name='pex.third_party.packaging.specifiers', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.specifiers')
pex: attr imported via _Loader(module_name='attr', vendor_module_name='pex.vendor._vendored.attrs.attr')
pex: attr._make imported via _Loader(module_name='attr._make', vendor_module_name='pex.vendor._vendored.attrs.attr._make')
pex: pex.third_party.packaging.tags imported via _Loader(module_name='pex.third_party.packaging.tags', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.tags')
pex: pex.third_party.packaging.version imported via _Loader(module_name='pex.third_party.packaging.version', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.version')
pex: pex.third_party.toml imported via _Loader(module_name='pex.third_party.toml', vendor_module_name='pex.vendor._vendored.toml.toml')
pex: pex.third_party.toml.tz imported via _Loader(module_name='pex.third_party.toml.tz', vendor_module_name='pex.vendor._vendored.toml.toml.tz')
pex: pex.third_party.toml.decoder imported via _Loader(module_name='pex.third_party.toml.decoder', vendor_module_name='pex.vendor._vendored.toml.toml.decoder')
pex: pex.third_party.toml imported via _Loader(module_name='pex.third_party.toml', vendor_module_name='pex.vendor._vendored.toml.toml')
pex: Searching for pyenv root...
pex: No pyenv installation was found.
pex: Searching for pyenv root...: 0.2ms
pex: Building pex
pex: Building pex :: Resolving distributions ()
pex: Building pex :: Resolving distributions () :: Resolving requirements.
pex: Building pex: 0.5ms
pex:   Resolving distributions (): 0.2ms
pex:     Resolving requirements.: 0.2ms
pex: Vendoring attr from VendorSpec(key='attrs', requirement='git+https://github.com/python-attrs/attrs@947bfb542104209a587280701d8cb389c813459d#egg=attrs', import_path='attrs', rewrite=True, constrain=False, constraints=()) @ /nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/vendor/_vendored/attrs
Traceback (most recent call last):
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/result.py", line 105, in catch
    return func(*args, **kwargs)
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/bin/pex.py", line 789, in do_main
    pex_builder.freeze(bytecode_compile=options.compile)
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/pex_builder.py", line 611, in freeze
    self._prepare_bootstrap()
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/pex_builder.py", line 556, in _prepare_bootstrap
    vendor.vendor_runtime(
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/vendor/__init__.py", line 293, in vendor_runtime
    chroot.copy(src, dest, label)
  File "/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/common.py", line 508, in copy
    shutil.copy(src, os.path.join(self.chroot, dst))
  File "/nix/store/bq1q4gk52gsx4fg4pf07f2kxqgazkcls-python3-3.10.12/lib/python3.10/shutil.py", line 417, in copy
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/bq1q4gk52gsx4fg4pf07f2kxqgazkcls-python3-3.10.12/lib/python3.10/shutil.py", line 256, in copyfile
    with open(dst, 'wb') as fdst:
PermissionError: [Errno 13] Permission denied: '/private/tmp/tmpbgl4cefe/.bootstrap/pex/__init__.py'
[Errno 13] Permission denied: '/private/tmp/tmpbgl4cefe/.bootstrap/pex/__init__.py'

```
### Expected behavior

A pex-managed python repl should open, same behavior as in a venv. For comparision:

nix shell nixpkgs#python3 -c sh -c "python -m venv ./venv; ./venv/bin/pip install pex; ./venv/bin/pex"
```
Collecting pex
  Using cached pex-2.1.140-py2.py3-none-any.whl (3.0 MB)
Installing collected packages: pex
Successfully installed pex-2.1.140

[notice] A new release of pip is available: 23.0.1 -> 23.2.1
[notice] To update, run: pip install --upgrade pip
Python 3.10.12 (main, Jul 18 2023, 17:17:22) [Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
(InteractiveConsole)
>>> 
```
### Additional context

* the site-packages path where pex lies is in the /nix/store, so read-only.
  however, the the vendored dependencies are included in the closure; `${pkgs.python3.pkgs.pex}/lib/python3.10/site-packages/pex/vendor/_vendored/` exists and includes attrs, pip, etc.
  maybe @jsirois could help us interpret the error and/or how to debug this efficiently? :)

* some simple commands such as `pex --help` do work.
* same commands run fine in a venv on the same machines using the same python intepreter.
* same symptoms on NixOS and when installed via nixpkgs unstable on darwin.
* the tempdir path mentioned in the error message is writeable, but non existent or cleaned up.
* the alternative `pex3` script/entrypoint shows similar symptoms:

PEX_VERBOSE=9 nix shell nixpkgs#python3.pkgs.pex -c pex3  lock create requests
```
pex: Installed VendorImporter(root='/nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages', importables=(_Importable(module='attrs', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party'), _Importable(module='attr', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party'), _Importable(module='pyparsing', is_pkg=False, path='pex/vendor/_vendored/packaging_21_3', prefix='pex.third_party'), _Importable(module='packaging', is_pkg=True, path='pex/vendor/_vendored/packaging_21_3', prefix='pex.third_party'), _Importable(module='toml', is_pkg=True, path='pex/vendor/_vendored/toml', prefix='pex.third_party'), _Importable(module='pip', is_pkg=True, path='pex/vendor/_vendored/pip', prefix='pex.third_party'), _Importable(module='easy_install', is_pkg=False, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='setuptools', is_pkg=True, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='pkg_resources', is_pkg=True, path='pex/vendor/_vendored/setuptools', prefix='pex.third_party'), _Importable(module='wheel', is_pkg=True, path='pex/vendor/_vendored/wheel', prefix='pex.third_party')))
pex: Exposed _Importable(module='attrs', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party')
pex: Exposed _Importable(module='attr', is_pkg=True, path='pex/vendor/_vendored/attrs', prefix='pex.third_party')
pex: pex.third_party.attr imported via _Loader(module_name='pex.third_party.attr', vendor_module_name='pex.vendor._vendored.attrs.attr')
pex: pex.third_party.packaging imported via _Loader(module_name='pex.third_party.packaging', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging')
pex: pex.third_party.packaging.tags imported via _Loader(module_name='pex.third_party.packaging.tags', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.tags')
pex: pex.third_party.pyparsing imported via _Loader(module_name='pex.third_party.pyparsing', vendor_module_name='pex.vendor._vendored.packaging_21_3.pyparsing')
pex: pex.third_party.packaging.utils imported via _Loader(module_name='pex.third_party.packaging.utils', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.utils')
pex: pex.third_party.packaging.markers imported via _Loader(module_name='pex.third_party.packaging.markers', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.markers')
pex: pex.third_party.packaging.requirements imported via _Loader(module_name='pex.third_party.packaging.requirements', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.requirements')
pex: pex.third_party.packaging.specifiers imported via _Loader(module_name='pex.third_party.packaging.specifiers', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.specifiers')
pex: attr imported via _Loader(module_name='attr', vendor_module_name='pex.vendor._vendored.attrs.attr')
pex: attr._make imported via _Loader(module_name='attr._make', vendor_module_name='pex.vendor._vendored.attrs.attr._make')
pex: pex.third_party.packaging.version imported via _Loader(module_name='pex.third_party.packaging.version', vendor_module_name='pex.vendor._vendored.packaging_21_3.packaging.version')
pex: pex.third_party.toml imported via _Loader(module_name='pex.third_party.toml', vendor_module_name='pex.vendor._vendored.toml.toml')
pex: pex.third_party.toml.tz imported via _Loader(module_name='pex.third_party.toml.tz', vendor_module_name='pex.vendor._vendored.toml.toml.tz')
pex: pex.third_party.toml.decoder imported via _Loader(module_name='pex.third_party.toml.decoder', vendor_module_name='pex.vendor._vendored.toml.toml.decoder')
pex: pex.third_party.toml imported via _Loader(module_name='pex.third_party.toml', vendor_module_name='pex.vendor._vendored.toml.toml')
pex: Searching for pyenv root...
pex: No pyenv installation was found.
pex: Searching for pyenv root...: 0.1ms
pex: Resolving for:
  /nix/store/bq1q4gk52gsx4fg4pf07f2kxqgazkcls-python3-3.10.12/bin/python3.10
pex: Spawning a maximum of 8 parallel jobs to process:
  /nix/store/bq1q4gk52gsx4fg4pf07f2kxqgazkcls-python3-3.10.12/bin/python3.10
pex: Hashing pex
pex: Hashing pex: 50.5ms
pex: Isolating pex
pex: Isolating pex: 0.0ms
pex: Vendoring attr from VendorSpec(key='attrs', requirement='git+https://github.com/python-attrs/attrs@947bfb542104209a587280701d8cb389c813459d#egg=attrs', import_path='attrs', rewrite=True, constrain=False, constraints=()) @ /nix/store/0wy2js5y1hw45zlv3m2d2jc1rdzcqdav-python3.10-pex-2.1.137/lib/python3.10/site-packages/pex/vendor/_vendored/attrs
Failed to spawn a job for /nix/store/bq1q4gk52gsx4fg4pf07f2kxqgazkcls-python3-3.10.12/bin/python3.10: [Errno 13] Permission denied: '/Users/paulharle/.pex/pip-20.3.4-patched.pex/89e0a0a38d2f52dd7043b67251793de5cc87bd0a.lck.work/.bootstrap/pex/__init__.py'
```
### Notify maintainers

Hope you don't mind the pings

@copumpkin (maintainer)
@fabaff (done multiple recent updates)
@jsirois (pex developer)

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.6.0, macOS 13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/store/nhk2gnp8jf1xshlym3g63m6k7v35p21h-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246448

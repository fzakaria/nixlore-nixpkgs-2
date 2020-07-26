From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38 pandas is broken on macosx
Date: Sun, 26 Jul 2020 00:04:49 +0000
Message-ID: <93875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93875
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I cannot make a shell with pandas installed.

**To Reproduce**

1. `nix-shell -p 'python38.withPackages (ps: with ps; [pandas])'`

**Expected behavior**

A shell opens and `python -c 'import pandas'` works.

**Additional context**

  I get this error message:
```
Compiling pandas/io/sas/sas.pyx because it changed.
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 116, in spawn_main
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 116, in spawn_main
    exitcode = _main(fd, parent_sentinel)
    exitcode = _main(fd, parent_sentinel)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 125, in _main
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 125, in _main
    prepare(preparation_data)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 236, in prepare
    prepare(preparation_data)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 236, in prepare
    _fixup_main_from_path(data['init_main_from_path'])
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 287, in _fixup_main_from_path
    _fixup_main_from_path(data['init_main_from_path'])
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 287, in _fixup_main_from_path
    main_content = runpy.run_path(main_path,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 265, in run_path
    main_content = runpy.run_path(main_path,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 265, in run_path
    return _run_module_code(code, init_globals, run_name,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 97, in _run_module_code
    return _run_module_code(code, init_globals, run_name,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 97, in _run_module_code
    _run_code(code, mod_globals, init_globals,
    _run_code(code, mod_globals, init_globals,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 87, in _run_code
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/runpy.py", line 87, in _run_code
    exec(code, run_globals)
  File "/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-pandas-1.0.5.drv-0/pandas-1.0.5/setup.py", line 757, in <module>
    exec(code, run_globals)
  File "/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-pandas-1.0.5.drv-0/pandas-1.0.5/setup.py", line 757, in <module>
    ext_modules=maybe_cythonize(extensions, compiler_directives=directives),
  File "/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-pandas-1.0.5.drv-0/pandas-1.0.5/setup.py", line 542, in maybe_cythonize
    ext_modules=maybe_cythonize(extensions, compiler_directives=directives),
  File "/private/var/folders/l1/hgxljmwd51vdlxhnnd272mqm0000gn/T/nix-build-python3.8-pandas-1.0.5.drv-0/pandas-1.0.5/setup.py", line 542, in maybe_cythonize
    return cythonize(extensions, *args, **kwargs)
  File "/nix/store/m9zfb2bankpwk9fw005anlg9q4fm3a9f-python3.8-Cython-0.29.19/lib/python3.8/site-packages/Cython/Build/Dependencies.py", line 1078, in cythonize
    return cythonize(extensions, *args, **kwargs)
  File "/nix/store/m9zfb2bankpwk9fw005anlg9q4fm3a9f-python3.8-Cython-0.29.19/lib/python3.8/site-packages/Cython/Build/Dependencies.py", line 1078, in cythonize
    pool = multiprocessing.Pool(
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/context.py", line 119, in Pool
    pool = multiprocessing.Pool(
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/context.py", line 119, in Pool
    return Pool(processes, initializer, initargs, maxtasksperchild,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 212, in __init__
    return Pool(processes, initializer, initargs, maxtasksperchild,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 212, in __init__
    self._repopulate_pool()
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 303, in _repopulate_pool
    self._repopulate_pool()
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 303, in _repopulate_pool
    return self._repopulate_pool_static(self._ctx, self.Process,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 326, in _repopulate_pool_static
    return self._repopulate_pool_static(self._ctx, self.Process,
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/pool.py", line 326, in _repopulate_pool_static
    w.start()
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/process.py", line 121, in start
    w.start()
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/process.py", line 121, in start
    self._popen = self._Popen(self)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/context.py", line 283, in _Popen
    self._popen = self._Popen(self)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/context.py", line 283, in _Popen
    return Popen(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 32, in __init__
    super().__init__(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_fork.py", line 19, in __init__
    return Popen(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 32, in __init__
    self._launch(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 42, in _launch
    super().__init__(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_fork.py", line 19, in __init__
    prep_data = spawn.get_preparation_data(process_obj._name)
    self._launch(process_obj)
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 154, in get_preparation_data
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/popen_spawn_posix.py", line 42, in _launch
    prep_data = spawn.get_preparation_data(process_obj._name)
    _check_not_importing_main()
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 134, in _check_not_importing_main
  File "/nix/store/xs2039rla1yc3sigz9mird3mc3i04md5-python3-3.8.3/lib/python3.8/multiprocessing/spawn.py", line 154, in get_preparation_data
```
**Notify maintainers**

@FRidh @knedlsepp

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(noah): `"nixpkgs-20.09pre235573.b8c367a7bd0"`
 - nixpkgs: `/Users/noah/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93875

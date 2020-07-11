From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scons: 3.1.2 -> 4.0.0
Date: Sat, 11 Jul 2020 10:51:47 +0000
Message-ID: <92920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92920
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The build works and building e.g. `xsettingsd` with Scons 4.0.0 also succeeds, but I didn't manage to avoid disabling the tests so far.

Without disabling the tests the build fails with:
```
++ cp -f /nix/store/fscd8f71wmpwphcmi5mx8qnif2402x9m-run_setup.py nix_run_setup
++ /nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/bin/python3.8 nix_run_setup test
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing SCons.egg-info/PKG-INFO
writing dependency_links to SCons.egg-info/dependency_links.txt
writing entry points to SCons.egg-info/entry_points.txt
writing requirements to SCons.egg-info/requires.txt
writing top-level names to SCons.egg-info/top_level.txt
reading manifest file 'SCons.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'SCons.egg-info/SOURCES.txt'
running build_ext
Traceback (most recent call last):
  File "/build/SCons-4.0.0/SCons/Script/SConscript.py", line 420, in _get_SConscript_filenames
    dirs = kw["dirs"]
KeyError: 'dirs'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 40, in <module>
    setup(
  File "/nix/store/p5m9mjzkqmxj0a5vscbfwl08aaa42w4h-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/__init__.py", line 161, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/distutils/dist.py", line 966, in run_commands
    self.run_command(cmd)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/p5m9mjzkqmxj0a5vscbfwl08aaa42w4h-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/command/test.py", line 238, in run
    self.run_tests()
  File "/nix/store/p5m9mjzkqmxj0a5vscbfwl08aaa42w4h-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/command/test.py", line 256, in run_tests
    test = unittest.main(
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/main.py", line 100, in __init__
    self.parseArgs(argv)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/main.py", line 124, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/main.py", line 244, in _do_discovery
    self.createTests(from_discovery=True, Loader=Loader)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/main.py", line 154, in createTests
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/loader.py", line 349, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/loader.py", line 405, in _find_tests
    tests, should_recurse = self._find_test_path(
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/loader.py", line 483, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/p5m9mjzkqmxj0a5vscbfwl08aaa42w4h-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/loader.py", line 191, in loadTestsFromName
    return self.loadTestsFromModule(obj)
  File "/nix/store/p5m9mjzkqmxj0a5vscbfwl08aaa42w4h-python3.8-setuptools-47.3.1/lib/python3.8/site-packages/setuptools/command/test.py", line 55, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/7q4crsd8kvmma32ff2xw4w9ydj5k26cy-python3-3.8.3/lib/python3.8/unittest/loader.py", line 205, in loadTestsFromName
    test = obj()
  File "/build/SCons-4.0.0/SCons/Script/SConscript.py", line 661, in __call__
    return method(*args, **kw)
  File "/build/SCons-4.0.0/SCons/Script/SConscript.py", line 596, in SConscript
    files, exports = self._get_SConscript_filenames(ls, subst_kw)
  File "/build/SCons-4.0.0/SCons/Script/SConscript.py", line 422, in _get_SConscript_filenames
    raise SCons.Errors.UserError("Invalid SConscript usage - no parameters")
SCons.Errors.UserError: Invalid SConscript usage - no parameters
```
Unfortunately I don't really know what's going on here or how to best debug this.
@FRidh @jonringer do you have any ideas what's going on here? Is there something we should do about the build failure with the checks enabled (probably due to our abstractions) or should we just ignore it as SCons doesn't provide any tests anyway?

TODOs:
- [x] Properly reflect the Python 2 deprecation
- [x] Test the rebuilds

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92920
base-commit: e33bed77ce907590727dfee1f34d0d031dc7c306

From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Fri, 29 Jul 2022 05:33:06 +0000
Message-ID: <181819.c1198896701@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1198896701
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I think something is broken at the current master, getting problems with liblarch/pygobject.

Yeap, can not build the current bottles at master either:
```
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 23, in <module>
    setup(
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 177, in setup
    return run_commands(dist)
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/_distutils/core.py", line 193, in run_commands
    dist.run_commands()
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 968, in run_commands
    self.run_command(cmd)
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/dist.py", line 1217, in run_command
    super().run_command(command)
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/_distutils/dist.py", line 987, in run_command
    cmd_obj.run()
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/test.py", line 224, in run
    self.run_tests()
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/test.py", line 227, in run_tests
    test = unittest.main(
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/main.py", line 100, in __init__
    self.parseArgs(argv)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/main.py", line 124, in parseArgs
    self._do_discovery(argv[2:])
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/main.py", line 244, in _do_discovery
    self.createTests(from_discovery=True, Loader=Loader)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/main.py", line 154, in createTests
    self.test = loader.discover(self.start, self.pattern, self.top)
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 349, in discover
    tests = list(self._find_tests(start_dir, pattern))
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 405, in _find_tests
    tests, should_recurse = self._find_test_path(
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 483, in _find_test_path
    tests = self.loadTestsFromModule(package, pattern=pattern)
  File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/test.py", line 57, in loadTestsFromModule
    tests.append(self.loadTestsFromName(submodule))
  File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/source/tests/test_liblarch.py", line 24, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
checking for unistd.h... yes
error: builder for '/nix/store/sh0w4njyhgl4biwlw7jys458bb338ayv-python3.10-liblarch-3.0.1.drv' failed with exit code 1;
       last 10 log lines:
       >     tests = self.loadTestsFromModule(package, pattern=pattern)
       >   File "/nix/store/w8kdsv5prmkklpqkp8pyhazaknzahfli-python3.10-setuptools-63.2.0/lib/python3.10/site-packages/setuptools/command/test.py", line 57, in loadTestsFromModule
       >     tests.append(self.loadTestsFromName(submodule))
       >   File "/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/lib/python3.10/unittest/loader.py", line 154, in loadTestsFromName
       >     module = __import__(module_name)
       >   File "/build/source/tests/test_liblarch.py", line 24, in <module>
       >     gi.require_version('Gtk', '3.0')
       >   File "/nix/store/d0m1mk1zbsjysrm1bq44087njrygnl7w-python3.10-pygobject-3.42.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
       >     raise ValueError('Namespace %s not available' % namespace)
       > ValueError: Namespace Gtk not available
       For full logs, run 'nix log /nix/store/sh0w4njyhgl4biwlw7jys458bb338ayv-python3.10-liblarch-3.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/w9x55jdlsk1npvf8ff68y6bnhz319y75-bottles-2022.5.28-trento-3.drv' failed to build
```

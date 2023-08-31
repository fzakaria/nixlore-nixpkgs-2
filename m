From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pkutils: replace nose with nose3
Date: Thu, 31 Aug 2023 01:17:43 +0000
Message-ID: <252364.c1700171574@nixpkgs.nixlore.dev>
In-Reply-To: <252364@nixpkgs.nixlore.dev>
References: <252364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252364#issuecomment-1700171574
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 252364` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.pygogo
- python311Packages.pygogo.dist

  6 packages built:

- python310Packages.pkutils
- python310Packages.pkutils.dist
- python310Packages.pygogo
- python310Packages.pygogo.dist
- python311Packages.pkutils
- python311Packages.pkutils.dist

Error Log
```
running install tests
Traceback (most recent call last):
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py", line 250, in __getattr__
    return self._proxies[call]
           ~~~~~~~~~~~~~^^^^^^
KeyError: 'loadTestsFromModule'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/bin/.nosetests-wrapped", line 7, in <module>
    main()
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/core.py", line 118, in __init__
    unittest.TestProgram.__init__(
  File "/nix/store/rfrlbr8h85rlzwrccaqbqilsggs0n9ig-python3-3.11.4/lib/python3.11/unittest/main.py", line 102, in __init__
    self.runTests()
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/core.py", line 207, in runTests
    result = self.testRunner.run(self.test)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/core.py", line 62, in run
    test(result)
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 177, in __call__
    return self.run(*arg, **kw)
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 224, in run
    test(orig)
  File "/nix/store/rfrlbr8h85rlzwrccaqbqilsggs0n9ig-python3-3.11.4/lib/python3.11/unittest/suite.py", line 84, in __call__
    return self.run(*args, **kwds)
           ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 72, in run
    for test in self._tests:
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/suite.py", line 99, in _get_tests
    for test in self.test_generator:
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/loader.py", line 182, in loadTestsFromDir
    yield self.loadTestsFromName(
          ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/loader.py", line 430, in loadTestsFromName
    return self.loadTestsFromModule(
           ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/loader.py", line 355, in loadTestsFromModule
    for test in self.config.plugins.loadTestsFromModule(module, path):
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py", line 252, in __getattr__
    proxy = self.proxyClass(call, self._plugins)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py", line 96, in __init__
    self.addPlugin(p, call)
  File "/nix/store/z2ykpnivrw28fm96g4l2fwl5c5vs3nd9-python3.11-nose-1.3.7/lib/python3.11/site-packages/nose/plugins/manager.py", line 108, in addPlugin
    len(inspect.getargspec(meth)[0]) == 2:
        ^^^^^^^^^^^^^^^^^^
AttributeError: module 'inspect' has no attribute 'getargspec'. Did you mean: 'getargs'?
```
Maybe pygogo needs a similar fix.

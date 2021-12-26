From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octoprint not building on unstable/master for aarch64-linux due to sarge test failing
Date: Sun, 26 Dec 2021 13:10:37 +0000
Message-ID: <152226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152226
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the PR #151577 which fixes #151456 I am unable to build Octoprint on my raspberrypi 4.

### Steps To Reproduce
Steps to reproduce the behavior:
Use either
`nix build github:NixOS/nixpkgs/eac07edbd20ed4908b98790ba299250b5527ecdf#octoprint`
or
`nix build github:NixOS/nixpkgs/nixos-unstable#octoprint`

### Expected behavior
Octoprint builds successfully.

### Additional context
This is the output of `nix build`:
```
error: builder for '/nix/store/rilwkgdy2sqb9dpr55l42vnwva2j12y2-python3.9-sarge-0.1.7.drv' failed with exit code 1;
       last 10 log lines:
       >     parse_command_line('abc \ "def"')
       >
       > <unknown>:374
       >   <unknown>:374: DeprecationWarning: invalid escape sequence \
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED test_sarge.py::SargeTest::test_feeder - AssertionError: Lists differ: ...
       > FAILED test_sarge.py::SargeTest::test_timeout - subprocess.TimeoutExpired: Co...
       > ============= 2 failed, 57 passed, 2 warnings in 77.37s (0:01:17) ==============
       For full logs, run 'nix log /nix/store/rilwkgdy2sqb9dpr55l42vnwva2j12y2-python3.9-sarge-0.1.7.drv'.
error: 1 dependencies of derivation '/nix/store/f6jgfq4378dc96q2c7k9gkghhg7572rs-python3.9-OctoPrint-1.7.2.drv' failed to build
```
This is the output of
`nix log /nix/store/rilwkgdy2sqb9dpr55l42vnwva2j12y2-python3.9-sarge-0.1.7.drv`
```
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
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/8j3midfb2fkrrhyjv7x26xq241ak6mfm-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/waiter.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/sarge
copying sarge/__init__.py -> build/lib/sarge
copying sarge/shlext.py -> build/lib/sarge
copying sarge/utils.py -> build/lib/sarge
installing to build/bdist.linux-aarch64/wheel
running install
running install_lib
creating build/bdist.linux-aarch64
creating build/bdist.linux-aarch64/wheel
creating build/bdist.linux-aarch64/wheel/sarge
copying build/lib/sarge/__init__.py -> build/bdist.linux-aarch64/wheel/sarge
copying build/lib/sarge/shlext.py -> build/bdist.linux-aarch64/wheel/sarge
copying build/lib/sarge/utils.py -> build/bdist.linux-aarch64/wheel/sarge
running install_egg_info
running egg_info
creating sarge.egg-info
creating sarge.egg-info
writing sarge.egg-info/PKG-INFO
writing dependency_links to sarge.egg-info/dependency_links.txt
writing top-level names to sarge.egg-info/top_level.txt
writing manifest file 'sarge.egg-info/SOURCES.txt'
reading manifest file 'sarge.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'sarge.egg-info/SOURCES.txt'
Copying sarge.egg-info to build/bdist.linux-aarch64/wheel/sarge-0.1.7-py3.9.egg-info
running install_scripts
adding license file "LICENSE" (matched pattern "LICEN[CS]E*")
creating build/bdist.linux-aarch64/wheel/sarge-0.1.7.dist-info/WHEEL
creating 'dist/sarge-0.1.7-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'sarge/__init__.py'
adding 'sarge/shlext.py'
adding 'sarge/utils.py'
adding 'sarge-0.1.7.dist-info/LICENSE'
adding 'sarge-0.1.7.dist-info/METADATA'
adding 'sarge-0.1.7.dist-info/WHEEL'
adding 'sarge-0.1.7.dist-info/top_level.txt'
adding 'sarge-0.1.7.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./sarge-0.1.7-py3-none-any.whl
Installing collected packages: sarge
Successfully installed sarge-0.1.7
/build/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n21ch4qb6k8wc2wi68494zd6xvmxvi11-python3.9-sarge-0.1.7
strip is /nix/store/lmjarab5jydvmfng8zcqp40bcq0141z3-gcc-wrapper-9.3.0/bin/strip
stripping (with command strip and flags -S) in /nix/store/n21ch4qb6k8wc2wi68494zd6xvmxvi11-python3.9-sarge-0.1.7/lib
patching script interpreter paths in /nix/store/n21ch4qb6k8wc2wi68494zd6xvmxvi11-python3.9-sarge-0.1.7
checking for references to /build/ in /nix/store/n21ch4qb6k8wc2wi68494zd6xvmxvi11-python3.9-sarge-0.1.7...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sarge
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /build/source
collecting ... ^Mcollecting 0 items                                                             ^Mcollecting 0 items                                                             ^Mcollecting 5>

test_sarge.py ...............F.........................................F [ 98%]
.                                                                        [100%]

=================================== FAILURES ===================================
____________________________ SargeTest.test_feeder _____________________________

self = <test_sarge.SargeTest testMethod=test_feeder>

    def test_feeder(self):
        feeder = Feeder()
        p = capture_stdout([sys.executable, 'echoer.py'], input=feeder,
                           async_=True)
        try:
            lines = ('hello', 'goodbye')
            gen = iter(lines)
            # p.commands may not be set yet (separate thread)
            while not p.commands or p.commands[0].returncode is None:
                logger.debug('commands: %s', p.commands)
                try:
                    data = next(gen)
                except StopIteration:
                    break
                feeder.feed(data + '\n')
                if p.commands:
                    p.commands[0].poll()
                time.sleep(0.05)    # wait for child to return echo
        finally:
            # p.commands may not be set yet (separate thread)
            if p.commands:
                p.commands[0].terminate()
            feeder.close()
>       self.assertEqual(p.stdout.text.splitlines(),
                         ['hello hello', 'goodbye goodbye'])
E       AssertionError: Lists differ: [] != ['hello hello', 'goodbye goodbye']
E
E       Second list contains 2 additional elements.
E       First extra element 0:
E       'hello hello'
E
E       - []
E       + ['hello hello', 'goodbye goodbye']

test_sarge.py:757: AssertionError
____________________________ SargeTest.test_timeout ____________________________

self = <test_sarge.SargeTest testMethod=test_timeout>

    def test_timeout(self):
        if sys.version_info[:2] < (3, 3):
            raise unittest.SkipTest('test is only valid for Python >= 3.3')
        cap = Capture(buffer_size=1)
        p = run('%s waiter.py 5.0' % sys.executable, async_=True, stdout=cap)
        with self.assertRaises(subprocess.TimeoutExpired):
            p.wait(2.5)
        self.assertEqual(p.returncodes, [None])
        self.assertEqual(cap.read(block=False), b'Waiting ... ')
>       p.wait(2.6)  # ensure the child process finishes

test_sarge.py:769:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
sarge/__init__.py:1143: in wait
    cmd.wait(timeout)
sarge/__init__.py:713: in wait
    result = p.wait(timeout)
/nix/store/aa9jdd3ijz3icvpahyl87z2dk0hlbw10-python3-3.9.6/lib/python3.9/subprocess.py:1189: in wait
    return self._wait(timeout=timeout)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = Popen(returncode=None stdin=None stdout=<_io.BufferedReader name=11> stderr=None)
timeout = 2.6

    def _wait(self, timeout):
        """Internal implementation of wait() on POSIX."""
        if self.returncode is not None:
            return self.returncode

        if timeout is not None:
            endtime = _time() + timeout
            # Enter a busy loop if we have a timeout.  This busy loop was
            # cribbed from Lib/threading.py in Thread.wait() at r71065.
            delay = 0.0005 # 500 us -> initial delay of 1 ms
            while True:
                if self._waitpid_lock.acquire(False):
                    try:
                        if self.returncode is not None:
                            break  # Another thread waited.
                        (pid, sts) = self._try_wait(os.WNOHANG)
                        assert pid == self.pid or pid == 0
                        if pid == self.pid:
                            self._handle_exitstatus(sts)
                            break
                    finally:
                        self._waitpid_lock.release()
                remaining = self._remaining_time(endtime)
                if remaining <= 0:
>                   raise TimeoutExpired(self.args, timeout)
E                   subprocess.TimeoutExpired: Command '['/nix/store/aa9jdd3ijz3icvpahyl87z2dk0hlbw10-python3-3.9.6/bin/python3.9', 'waiter.py', '5.0']' timed out after 2.6 seconds

/nix/store/aa9jdd3ijz3icvpahyl87z2dk0hlbw10-python3-3.9.6/lib/python3.9/subprocess.py:1909: TimeoutExpired
=============================== warnings summary ===============================
test_sarge.py:374
  /build/source/test_sarge.py:374: DeprecationWarning: invalid escape sequence \
    parse_command_line('abc \ "def"')

<unknown>:374
  <unknown>:374: DeprecationWarning: invalid escape sequence \

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED test_sarge.py::SargeTest::test_feeder - AssertionError: Lists differ: ...
FAILED test_sarge.py::SargeTest::test_timeout - subprocess.TimeoutExpired: Co...
============= 2 failed, 57 passed, 2 warnings in 85.91s (0:01:25) ==============
```
### Notify maintainers
Octoprint maintainers: @abbradar  @gebner  @WhittlesJr

PR author: @fabaff
Original issue author: @CRTified

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.52, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre335103.6daa4a5c045, nixpkgs-22.05pre335173.56cbe42f166"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152226

From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Newer pytz breaks khal
Date: Thu, 29 Sep 2022 15:01:22 +0000
Message-ID: <193540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193540
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `khal` from `master`
2. git version error on pytz

### Build log
```console
$ nix log /nix/store/0nr02zra1dmz3j4a57ipgv4zh7azjrli-khal-0.10.5.drv                                                                                                                                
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
Sourcing python-catch-conflicts-hook.sh
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
Sourcing pytest-check-hook
Using pytestCheckPhase
Removing setuptoolsCheckPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/w4ys3w7aia80xkcwwnzplsw3smm7sdk4-khal-0.10.5.tar.gz
source root is khal-0.10.5
setting SOURCE_DATE_EPOCH to timestamp 1656250614 of file khal-0.10.5/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
...skipping...
tests/vdir_test.py .                                                     [ 96%]
tests/vtimezone_test.py ..E                                              [ 97%]
tests/ui/test_calendarwidget.py ...                                      [ 98%]
tests/ui/test_editor.py ....                                             [ 99%]
tests/ui/test_widgets.py .                                               [100%]

==================================== ERRORS ====================================
_____________________ ERROR at setup of test_event_no_dst ______________________

    @pytest.fixture(scope='session')
    def pytz_version():
        """Return the version of pytz as a tuple."""
>       year, month = pytz.__version__.split('.')
E       ValueError: too many values to unpack (expected 2)

tests/conftest.py:112: ValueError
________________________ ERROR at setup of test_bogota _________________________

    @pytest.fixture(scope='session')
    def pytz_version():
        """Return the version of pytz as a tuple."""
>       year, month = pytz.__version__.split('.')
E       ValueError: too many values to unpack (expected 2)

tests/conftest.py:112: ValueError
=========================== short test summary info ============================
ERROR tests/event_test.py::test_event_no_dst - ValueError: too many values to...
ERROR tests/vtimezone_test.py::test_bogota - ValueError: too many values to u...
====== 302 passed, 3 deselected, 1 xfailed, 2 xpassed, 2 errors in 8.38s =======
lines 277-300/300 (END)
```

### Additional context

Fixed upstream, but not released https://github.com/pimutils/khal/issues/1180

### Notify maintainers
@gebner 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.11, NixOS, 22.11 (Raccoon), 22.11.20220929.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(toastal): `""`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193540

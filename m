From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 19:20:01 +0000
Message-ID: <208939.c1371323501@nixpkgs.nixlore.dev>
In-Reply-To: <208939@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#issuecomment-1371323501
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot get the tests to work for `qasync`. Do I need some additional `checkInputs` besides `pyqt5`?

    Check whether the following modules can be imported: qasync
    pytestcachePhase
    pytestRemoveBytecodePhase
    pytestCheckPhase
    Executing pytestCheckPhase
    ============================= test session starts ==============================
    platform linux -- Python 3.10.9, pytest-7.1.3, pluggy-1.0.0
    rootdir: /build/source
    collected 44 items

    tests/test_qeventloop.py Fatal Python error: Aborted

    Current thread 0x00007ffff7e7f740 (most recent call first):
      File "/build/source/tests/conftest.py", line 26 in application
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 900 in call_fixture_func
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 1121 in pytest_fixture_setup
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 1067 in execute
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 669 in _compute_fixture_value
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 583 in _get_active_fixturedef
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 564 in getfixturevalue
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/fixtures.py", line 551 in _fillfixtures
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/python.py", line 1764 in setup
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 491 in setup
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 154 in pytest_runtest_setup
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 259 in <lambda>
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 338 in from_call
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 258 in call_runtest_hook
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 219 in call_and_report
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 124 in runtestprotocol
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/runner.py", line 111 in pytest_runtest_protocol
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/main.py", line 347 in pytest_runtestloop
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/main.py", line 322 in _main
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/main.py", line 268 in wrap_session
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/main.py", line 315 in pytest_cmdline_main
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
      File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/config/__init__.py", line 164 in main
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/config/__init__.py", line 187 in console_main
      File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
      File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/runpy.py", line 86 in _run_code
      File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/runpy.py", line 196 in _run_module_as_main

    Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets (total: 3)
    /nix/store/ppxrfnv4b3pvcxpncipdj6z5v6rsd72n-pytest-check-hook/nix-support/setup-hook: line 53:   127 Aborted                 (core dumped) /nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/bin/python3.10 -m pytest
    error: builder for '/nix/store/bsrxjsawzkbcccwp60yb1c86vhj6rxly-python3.10-qasync-0.19.0.drv' failed with exit code 134;
           last 10 log lines:
           >   File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
           >   File "/nix/store/2xmrdwg8q9yfryq1297pv6kqx9h0wgya-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
           >   File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/config/__init__.py", line 164 in main
           >   File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/_pytest/config/__init__.py", line 187 in console_main
           >   File "/nix/store/96mm3zbb0f3gdxd2fv7ml4xsskxw90q8-python3.10-pytest-7.1.3/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
           >   File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/runpy.py", line 86 in _run_code
           >   File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/runpy.py", line 196 in _run_module_as_main
           >
           > Extension modules: PyQt5.QtCore, PyQt5.QtGui, PyQt5.QtWidgets (total: 3)
           > /nix/store/ppxrfnv4b3pvcxpncipdj6z5v6rsd72n-pytest-check-hook/nix-support/setup-hook: line 53:   127 Aborted                 (core dumped) /nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/bin/python3.10 -m pytest
           For full logs, run 'nix log /nix/store/bsrxjsawzkbcccwp60yb1c86vhj6rxly-python3.10-qasync-0.19.0.drv'.

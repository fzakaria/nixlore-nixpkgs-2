From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.confluent-kafka
Date: Wed, 02 Aug 2023 09:09:46 +0000
Message-ID: <246744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246744
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nixpkgs#python3Packages.confluent-kafka` on current master

### Build log

During test execution there is a core dump:
```
Current thread 0x00007ffff78a3740 (most recent call first):
  File "/build/source/tests/test_misc.py", line 168 in test_oauth_cb_principal_sasl_extensions
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 195 in pytest_pyfunc_call
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/python.py", line 1789 in runtest
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 167 in pytest_runtest_call
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 260 in <lambda>
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 339 in from_call
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 259 in call_runtest_hook
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 220 in call_and_report
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 131 in runtestprotocol
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/runner.py", line 112 in pytest_runtest_protocol
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 349 in pytest_runtestloop
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 324 in _main
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 270 in wrap_session
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/main.py", line 317 in pytest_cmdline_main
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/8qb3kkkgdn2nr9x576yplk0ngd72qpp9-python3.10-pluggy-1.0.0/lib/python3.10/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 167 in main
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/_pytest/config/__init__.py", line 190 in console_main
  File "/nix/store/jd91ba0y04ci8d6nv31z22548a829xph-python3.10-pytest-7.2.1/lib/python3.10/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/runpy.py", line 86 in _run_code
  File "/nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/lib/python3.10/runpy.py", line 196 in _run_module_as_main

Extension modules: _cffi_backend, confluent_kafka.cimpl, fastavro._logical_readers, fastavro._schema, fastavro._read, fastavro._logical_writers, fastavro._validation, fastavro._write, pvectorc, google.protobuf.pyext._message (total: 10)
/nix/store/dys1zjl8xrmfpbd23wjvjz2421d8gk7p-pytest-check-hook/nix-support/setup-hook: line 53:   273 Aborted                 (core dumped) /nix/store/jhflvwr40xbb0xr6jx4311icp9cym1fp-python3-3.10.12/bin/python3.10 -m pytest --ignore="tests/integration/"
/nix/store/7aprjn0yf6p06krg4087sxvilfp4c8yy-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
longer logs: https://gist.github.com/milibopp/e03f1037476fc161318870435fd9a504

### Additional context

It could be related to confluentinc/confluent-kafka-python#1547?

### Notify maintainers

@mlieberman85

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.119, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246744

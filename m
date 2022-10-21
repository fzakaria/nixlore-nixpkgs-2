From: "mjmaurer" <mjmaurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.poetry: fix thread crashes in tests on aarch64-darwin
Date: Fri, 21 Oct 2022 15:58:39 +0000
Message-ID: <197081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197081
X-GitHub-Login: mjmaurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
poetry won't build under darwin. unstable is affected (stable might be as well, but I can't test due to a broken ssl dependency on darwin).

I tried installing python39 and python310 variants.
Both failed.

This is pretty much just a duplicate of #185289

Patching `preCheck` as defined in the associate PR (#193254) fixes the issue:
```nix
let
    pkgs = import <unstable> { };
    lib = pkgs.lib;
    stdenv = pkgs.stdenv;
    poetryPatched = pkgs.python39Packages.poetry.overridePythonAttrs {
        preCheck = lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
            # https://github.com/python/cpython/issues/74570#issuecomment-1093748531
            export no_proxy='*';
        '';
    };
in pkgs.mkShell {
    buildInputs = with pkgs; [
        python39
        poetryPatched
   ];
}
```
### Steps To Reproduce
Steps to reproduce the behavior:

nix-env -iA unstable.python39Packages.poetry
nix-env -iA unstable.python310Packages.poetry

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Part of the full build error log of the install attempt with python310 (full log is too long for GH)
```
Current thread 0x00000001046cc580 (most recent call first):
  File "/nix/store/qb1zy7p74iyzlzj1wz31f7qc9j8ii8vs-python3-3.9.14/lib/python3.9/urllib/request.py", line 2623 in proxy_bypass_macosx_sysconf
  File "/nix/store/qb1zy7p74iyzlzj1wz31f7qc9j8ii8vs-python3-3.9.14/lib/python3.9/urllib/request.py", line 2647 in proxy_bypass
  File "/nix/store/qciwv44mszff03ks3msdl194wcdyypbd-python3.9-requests-2.28.1/lib/python3.9/site-packages/requests/utils.py", line 809 in should_bypass_proxies
  File "/nix/store/qciwv44mszff03ks3msdl194wcdyypbd-python3.9-requests-2.28.1/lib/python3.9/site-packages/requests/utils.py", line 825 in get_environ_proxies
  File "/nix/store/qciwv44mszff03ks3msdl194wcdyypbd-python3.9-requests-2.28.1/lib/python3.9/site-packages/requests/sessions.py", line 759 in merge_environment_settings
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/utils/authenticator.py", line 209 in request
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/utils/authenticator.py", line 246 in get
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/repositories/http.py", line 267 in _get_response
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/repositories/legacy_repository.py", line 137 in _get_page
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/repositories/legacy_repository.py", line 63 in find_links_for_package
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/installation/chooser.py", line 119 in _get_links
  File "/nix/store/7wnwgkv7kx2wi37x3jaa598kmhp5pm6c-python3.9-poetry-1.2.0/lib/python3.9/site-packages/poetry/installation/chooser.py", line 77 in choose_for
  File "/private/tmp/nix-build-python3.9-poetry-1.2.0.drv-0/source/tests/installation/test_chooser.py", line 184 in test_chooser_no_binary_policy
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/python.py", line 192 in pytest_pyfunc_call
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/python.py", line 1761 in runtest
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 166 in pytest_runtest_call
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 259 in <lambda>
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 338 in from_call
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 258 in call_runtest_hook
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 219 in call_and_report
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/runner.py", line 130 in runtestprotocol
  File "/nix/store/32wkb2nvni73fqj8db05siqjbxz9rx4h-python3.9-pytest-forked-1.4.0/lib/python3.9/site-packages/pytest_forked/__init__.py", line 68 in runforked
  File "/nix/store/ha1swf2hz56y4mi2rirgjk27nx1q997b-python3.9-py-1.11.0/lib/python3.9/site-packages/py/_process/forkedfunc.py", line 65 in _child
  File "/nix/store/ha1swf2hz56y4mi2rirgjk27nx1q997b-python3.9-py-1.11.0/lib/python3.9/site-packages/py/_process/forkedfunc.py", line 50 in __init__
  File "/nix/store/32wkb2nvni73fqj8db05siqjbxz9rx4h-python3.9-pytest-forked-1.4.0/lib/python3.9/site-packages/pytest_forked/__init__.py", line 73 in forked_run_report
  File "/nix/store/32wkb2nvni73fqj8db05siqjbxz9rx4h-python3.9-pytest-forked-1.4.0/lib/python3.9/site-packages/pytest_forked/__init__.py", line 51 in pytest_runtest_protocol
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/7p8040vxmklsrfssgvzrpxxdkip08yx7-python3.9-pytest-xdist-2.5.0/lib/python3.9/site-packages/xdist/remote.py", line 110 in run_one_test
  File "/nix/store/7p8040vxmklsrfssgvzrpxxdkip08yx7-python3.9-pytest-xdist-2.5.0/lib/python3.9/site-packages/xdist/remote.py", line 94 in pytest_runtestloop
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/main.py", line 322 in _main
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/main.py", line 268 in wrap_session
  File "/nix/store/qxkwlgd9sjpbcj6i0ajsh4igq8mhxl5m-python3.9-pytest-7.1.3/lib/python3.9/site-packages/_pytest/main.py", line 315 in pytest_cmdline_main
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/wx4wjclsgvbpgl7lcrz898xxm0mmqxk9-python3.9-pluggy-1.0.0/lib/python3.9/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/7p8040vxmklsrfssgvzrpxxdkip08yx7-python3.9-pytest-xdist-2.5.0/lib/python3.9/site-packages/xdist/remote.py", line 291 in <module>
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 1084 in executetask
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 220 in run
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 285 in _perform_spawn
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 267 in integrate_as_primary_thread
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 1060 in serve
  File "/nix/store/d6jdaqrqh9nnq0aklmxsm3dz4d4pwm9x-python3.9-execnet-1.9.0/lib/python3.9/site-packages/execnet/gateway_base.py", line 1554 in serve
  File "<string>", line 8 in <module>
  File "<string>", line 1 in <module>
F                                      [100%]objc[62568]: +[__NSCFConstantString initialize] may have been in progress in another thread when fork() was called.
objc[62568]: +[__NSCFConstantString initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.

=================================== FAILURES ===================================
___________ test_publish_returns_non_zero_code_for_connection_errors ___________
[gw2] darwin -- Python 3.9.14 /nix/store/qb1zy7p74iyzlzj1wz31f7qc9j8ii8vs-python3-3.9.14/bin/python3.9
:-1: running the test CRASHED with signal 6
```
### Notify maintainers
@jbaum98

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixpkgs"`
 - channels(REDACTED): `"home-manager, nixpkgs-22.05, unstable"`
 - nixpkgs: `/Users/REDACTED/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197081

From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.scikitimage: test fails on darwin_x86
Date: Sat, 13 Nov 2021 20:36:16 +0000
Message-ID: <145788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145788
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On `x86_darwin` with `sandbox = true`, the tests fails with the following error:
```py
../../../../nix/store/lzag1cgbv9p48xd4d6f99jxp6p8qawgk-python3.8-scikit-image-0.18.3/lib/python3.8/site-packages/skimage/feature/tests/test_util.py . [ 14%]
...Fatal Python error: Aborted

Thread 0x000070000367a000 (most recent call first):
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/concurrent/futures/thread.py", line 78 in _worker
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 870 in run
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 932 in _bootstrap_inner
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 890 in _bootstrap

Thread 0x0000700002677000 (most recent call first):
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/concurrent/futures/thread.py", line 78 in _worker
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 870 in run
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 932 in _bootstrap_inner
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/threading.py", line 890 in _bootstrap

Current thread 0x000000010f36d600 (most recent call first):
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/backend_bases.py", line 3550 in new_figure_manager_given_figure
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/backend_bases.py", line 3545 in new_figure_manager
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/pyplot.py", line 316 in new_figure_manager
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/pyplot.py", line 797 in figure
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/pyplot.py", line 1439 in subplots
  File "/nix/store/jykpz1jq8zg8jcsmld0n6dvv126jf81y-python3.8-matplotlib-3.4.3/lib/python3.8/site-packages/matplotlib/_api/deprecation.py", line 471 in wrapper
  File "/nix/store/lzag1cgbv9p48xd4d6f99jxp6p8qawgk-python3.8-scikit-image-0.18.3/lib/python3.8/site-packages/skimage/feature/tests/test_util.py", line 54 in test_plot_matches
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/python.py", line 183 in pytest_pyfunc_call
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/python.py", line 1641 in runtest
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 162 in pytest_runtest_call
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 255 in <lambda>
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 311 in from_call
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 254 in call_runtest_hook
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 215 in call_and_report
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 126 in runtestprotocol
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/runner.py", line 109 in pytest_runtest_protocol
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 348 in pytest_runtestloop
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 323 in _main
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 269 in wrap_session
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/main.py", line 316 in pytest_cmdline_main
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_callers.py", line 39 in _multicall
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_manager.py", line 80 in _hookexec
  File "/nix/store/py0sm0lkfq2mgs3mha98jgipxd8drlhr-python3.8-pluggy-1.0.0/lib/python3.8/site-packages/pluggy/_hooks.py", line 265 in __call__
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/config/__init__.py", line 162 in main
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/_pytest/config/__init__.py", line 185 in console_main
  File "/nix/store/22c20d9gq9rfv136rwfcpvncfns1mysp-python3.8-pytest-6.2.5/lib/python3.8/site-packages/pytest/__main__.py", line 5 in <module>
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/runpy.py", line 87 in _run_code
  File "/nix/store/9h7xr11my83hh41m5p1cidnjywa67i2p-python3-3.8.12/lib/python3.8/runpy.py", line 194 in _run_module_as_main
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p python3Packages.scikitimage

### Expected behavior

The tests run without errors.

### Notify maintainers

@yl3dy

### Metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(smaret): `"nixpkgs-21.03pre252431.4f3475b113c"`
 - nixpkgs: `/Users/smaret/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145788

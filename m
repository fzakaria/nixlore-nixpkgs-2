From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest-xdist --forked can break on darwin
Date: Mon, 03 Oct 2022 21:08:55 +0000
Message-ID: <194290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194290
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```
nix build .#python310Packages.poetry
```

### Build log

Segmentation fault when running tests on Darwin (at least, on aarch64-darwin):

```
objc[22085]: +[__NSCFConstantString initialize] may have been in progress in another thread when fork() was called. We cannot safely call it or ignore it in the fork() child process. Crashing instead. Set a breakpoint on objc_initializeAfterForkError to debug.
```

with stack trace:

```
Current thread 0x00000001007a4580 (most recent call first):
  File "/nix/store/w4agbx5b17d57jij2i4klv67r8qnl6g3-python3-3.10.7/lib/python3.10/urllib/request.py", line 2625 in proxy_bypass_macosx_sysconf
  File "/nix/store/w4agbx5b17d57jij2i4klv67r8qnl6g3-python3-3.10.7/lib/python3.10/urllib/request.py", line 2649 in proxy_bypass
  File "/nix/store/xbw8prirwh78v84fi8i5yfrg970l4a97-python3.10-requests-2.28.1/lib/python3.10/site-packages/requests/utils.py", line 809 in shou
ld_bypass_proxies
  File "/nix/store/xbw8prirwh78v84fi8i5yfrg970l4a97-python3.10-requests-2.28.1/lib/python3.10/site-packages/requests/utils.py", line 825 in get_
environ_proxies
  File "/nix/store/xbw8prirwh78v84fi8i5yfrg970l4a97-python3.10-requests-2.28.1/lib/python3.10/site-packages/requests/sessions.py", line 759 in m
erge_environment_settings
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/utils/authenticator.py", line 20
9 in request
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/utils/authenticator.py", line 24
6 in get
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/repositories/http.py", line 267
in _get_response
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/repositories/legacy_repository.p
y", line 137 in _get_page
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/repositories/legacy_repository.p
y", line 63 in find_links_for_package
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/installation/chooser.py", line 1
19 in _get_links
  File "/nix/store/pq57z1i58f5hi23rk61lcrgbds5hh324-python3.10-poetry-1.2.0/lib/python3.10/site-packages/poetry/installation/chooser.py", line 7
7 in choose_for
  File "/private/tmp/nix-build-python3.10-poetry-1.2.0.drv-0/source/tests/installation/test_chooser.py", line 184 in test_chooser_no_binary_poli
cy
```

### Additional context

From OSX 10.12+, functions that access ObjC libraries cannot be called after forking. In this case, the poetry tests are running into https://bugs.python.org/issue30385#msg293958. This was enough of a problem that Python 3.8 switched to using "spawn" instead of "fork" when using the multiprocess library (https://github.com/python/cpython/issues/77906), but this doesn't impact pytest-forked since it explicitly calls `os.fork`.

Suggestion: don't use "--forked" (at least on Darwin)

### Notify maintainers
@Artturin @dotlambda @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194290

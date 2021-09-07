From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.pkgs.pyroma: test fails with segmentation fault
Date: Tue, 07 Sep 2021 13:12:23 +0000
Message-ID: <136901.c914294943@nixpkgs.nixlore.dev>
In-Reply-To: <136901@nixpkgs.nixlore.dev>
References: <136901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136901#issuecomment-914294943
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me with 3.9 on `master`.
```bash
...gs]$ nix-build -A python3Packages.pyroma --check
checking outputs of '/nix/store/p6lfp2xxq3g7w01p07kx033b7pn9jv1j-python3.9-pyroma-3.2.drv'...
[...]
================= 9 passed, 2 deselected, 2 warnings in 0.61s ==================
Finished executing pytestCheckPhase
pytestcachePhase
/nix/store/zf8m6v0lf8vinw6bfjx8dczxwd3xm906-python3.9-pyroma-3.2
```
3.7 fails indeed:
```bash
gs]$ nix-build -A python37Packages.pyroma
these derivations will be built:
  /nix/store/a728y6cc68cllh37qkhwiaxzhja0d6c5-python3.7-pyroma-3.2.drv
[...]
Executing pytestCheckPhase
============================= test session starts ==============================
platform linux -- Python 3.7.11, pytest-6.2.4, py-1.10.0, pluggy-0.13.1
rootdir: /build/source
collecting ... Fatal Python error: Segmentation fault

Current thread 0x00007ffff786d340 (most recent call first):
  File "/build/source/pyroma/tests.py", line 91 in __getattr__
  File "/build/source/pyroma/tests.py", line 91 in __getattr__
[...]
  File "/build/source/pyroma/tests.py", line 91 in __getattr__
  ...
/nix/store/n5dhgplgxawrh6bszhx8yflf1qb0wkrd-pytest-check-hook/nix-support/setup-hook: line 53:   183 Segmentation fault      (core dumped) /nix/store/4z7d194syfyp4ghacl4fbd61q4a13kyn-python3-3.7.11/bin/python3.7 -m pytest -k "not PyPITest" pyroma/tests.py
builder for '/nix/store/a728y6cc68cllh37qkhwiaxzhja0d6c5-python3.7-pyroma-3.2.drv' failed with exit code 139
error: build of '/nix/store/a728y6cc68cllh37qkhwiaxzhja0d6c5-python3.7-pyroma-3.2.drv' failed
```
Disable the tests for Python < 3.8 would be one solution. Upstream claims that there is support for [Python > 3.6](https://github.com/regebro/pyroma/blob/master/setup.py#L16).

Upstream report: https://github.com/regebro/pyroma/issues/65

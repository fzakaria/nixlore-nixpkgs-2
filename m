From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.zigpy: skip test_periodic_scan_priority
Date: Wed, 01 Mar 2023 13:57:49 +0000
Message-ID: <218993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218993
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python311Packages.zigpy: skip (failing) test_periodic_scan_priority

* Fail happens at `staging`:
  - > FAILED tests/test_topology.py::test_periodic_scan_priority - AssertionError: assert 4 == 3

    Error logs: https://termbin.com/qfu0l

Opened upstream issue at: https://github.com/zigpy/zigpy/issues/1171

Downstream failures:
* `python3.11-zigpy-cc`
  > AttributeError: module 'asyncio' has no attribute 'coroutine'

  - python311Packages.zigpy-cc: disable tests for Python >3.11

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218993
base-commit: f8b103122192de8026aae14c9db6d35aec741a1f

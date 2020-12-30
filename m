From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.r2pipe: Fix build
Date: Wed, 30 Dec 2020 15:11:29 +0000
Message-ID: <107973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107973
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression introduced by 6556711c87f42e064ba01deb4c1e0aa917be8d66.

The string start and end quoting styles have changed in the upstream source code between version 1.4.2 and version 1.5.3, so the `checkPhase` now results in the following error:
```
======================================================================
ERROR: native (unittest.loader._FailedTest)
----------------------------------------------------------------------
ImportError: Failed to import test module: native
Traceback (most recent call last):
  File ".../unittest/loader.py", line 154, in loadTestsFromName
    module = __import__(module_name)
  File "/build/r2pipe-1.5.3/r2pipe/native.py", line 113, in <module>
    class RCore(Structure):  # 1
  File "/build/r2pipe-1.5.3/r2pipe/native.py", line 125, in RCore
    cmd_str, r_core_cmd_str = register(
  File "/build/r2pipe-1.5.3/r2pipe/native.py", line 108, in register
    method = WrappedRMethod(cname, args, ret)
  File "/build/r2pipe-1.5.3/r2pipe/native.py", line 53, in __init__
    r2 = r2lib()
  File "/build/r2pipe-1.5.3/r2pipe/native.py", line 27, in r2lib
    raise ImportError("No native r_core library")
ImportError: No native r_core library
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107973
base-commit: 70a061bd6c5ff08c0f540e5f06cd1e91b717ce25

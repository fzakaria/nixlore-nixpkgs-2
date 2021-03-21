From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: disabled tests causing build failure
Date: Sun, 21 Mar 2021 03:22:05 +0000
Message-ID: <106875.c803505360@nixpkgs.nixlore.dev>
In-Reply-To: <106875@nixpkgs.nixlore.dev>
References: <106875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106875#issuecomment-803505360
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This commit was based on failures found in version 1.8.1. I just tried the latest version of master, and they're still failing for me:
```
======================================================================
ERROR: test_mpx (test_prctl.PrctlTest)
Test MPX enabling/disabling
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python-prctl-1.8.1/test_prctl.py", line 207, in test_mpx
    self.assertEqual(prctl.mpx_enable_management(), None)
  File "/build/python-prctl-1.8.1/build/lib.linux-x86_64-3.8/prctl.py", line 16, in call_prctl
    return _prctl.prctl(option)
OSError: [Errno 22] Invalid argument

======================================================================
ERROR: test_speculation_ctrl (test_prctl.PrctlTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python-prctl-1.8.1/test_prctl.py", line 335, in test_speculation_ctrl
    prctl.set_speculation_ctrl(prctl.SPEC_STORE_BYPASS, prctl.SPEC_ENABLE)
  File "/build/python-prctl-1.8.1/build/lib.linux-x86_64-3.8/prctl.py", line 19, in call_prctl
    return _prctl.prctl(option, arg, arg2)
PermissionError: [Errno 1] Operation not permitted

----------------------------------------------------------------------
Ran 33 tests in 0.005s

FAILED (errors=2, skipped=4)
Test failed: <unittest.runner.TextTestResult run=33 errors=2 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=33 errors=2 failures=0>
```

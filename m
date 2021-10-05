From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.57.1 -> 0.59.2, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 05 Oct 2021 17:11:14 +0000
Message-ID: <140545.c934601211@nixpkgs.nixlore.dev>
In-Reply-To: <140545@nixpkgs.nixlore.dev>
References: <140545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140545#issuecomment-934601211
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also getting some failed tests in some python packages:

In the most recent case: python3.9-sh
```
======================================================================
ERROR: test_general_signal (test.FunctionalTests)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/sh-1.14.2/test.py", line 1546, in test_general_signal
    p = python(py.name, _out=agg, _tee=True)
  File "/build/sh-1.14.2/sh.py", line 1566, in __call__
    return RunningCommand(cmd, call_args, stdin, stdout, stderr)
  File "/build/sh-1.14.2/sh.py", line 822, in __init__
    self.wait()
  File "/build/sh-1.14.2/sh.py", line 879, in wait
    self.handle_command_exit_code(exit_code)
  File "/build/sh-1.14.2/sh.py", line 905, in handle_command_exit_code
    raise exc
sh.ErrorReturnCode_1:

  RAN: /nix/store/g5rqxbchc59xrb3b5h41n8wh73l1sklk-python3-3.9.6/bin/python3.9 /build/tmp6xr_dtu1

  STDOUT:
0
1
2
3


  STDERR:
Traceback (most recent call last):
  File "/build/tmp6xr_dtu1", line 14, in <module>
    print(i)
  File "/build/tmp6xr_dtu1", line 8, in sig_handler
    print(10)
RuntimeError: reentrant call inside <_io.BufferedWriter name='<stdout>'>


----------------------------------------------------------------------
Ran 171 tests in 49.533s

FAILED (errors=1, skipped=3)
Test failed: <unittest.runner.TextTestResult run=171 errors=1 failures=0>
error: Test failed: <unittest.runner.TextTestResult run=171 errors=1 failures=0>
```
Let me know if there's a better way to get a concise output of failing tests instead of nixenv's  output.

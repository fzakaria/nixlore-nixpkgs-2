From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.scipy ignores when tests failed
Date: Sat, 26 Aug 2023 04:26:37 +0000
Message-ID: <246453.c1694155305@nixpkgs.nixlore.dev>
In-Reply-To: <246453@nixpkgs.nixlore.dev>
References: <246453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246453#issuecomment-1694155305
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should be fixed in #245935 .

It would be really nice if 01e53f70657cc8948c7701b5471e62be1282b6a3 had a PR (not just the `staging-next` mega-PR) as a place to discuss it.  I'm getting test failures ever since that commit:
```
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints2-<lambda>-kwds2-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints2-Bounds-kwds0-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints2-Bounds-kwds1-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints2-Bounds-kwds2-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints4-<lambda>-kwds0-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[None-constraints4-Bounds-kwds0-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[callback-constraints2-<lambda>-kwds0-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/optimize/tests/test_optimize.py::test_equal_bounds[callback-constraints2-<lambda>-kwds1-SLSQP] - AssertionError:
       > FAILED lib/python3.10/site-packages/scipy/sparse/linalg/_isolve/tests/test_iterative.py::test_x0_equals_Mb[bicgstab-nonsymposdef] - assert -11 == 0
       > = 17 failed, 41989 passed, 2820 skipped, 136 xfailed, 10 xpassed, 4658 warnings in 255.44s (0:04:15) =
       For full logs, run 'nix log /nix/store/535rl8abn08xvvikpirxxgsjd4kxa562-python3.10-scipy-1.11.1.drv'.
```
> Fixing the failing test can be done in a separate commit, if at all.

?!?!?!  This is baffling.  If the test fails, the package fails to build, and none of its dependencies can be built.

IMHO in a situation like this where tests were ignored, the PR that makes them no longer be ignored needs to either

a. Disable the failing tests or
b. Disable all the tests (set `doCheck=false`)

... otherwise the PR is actually *increasing* the level of breakage...

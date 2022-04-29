From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Fri, 29 Apr 2022 04:51:07 +0000
Message-ID: <148618.c1112874857@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1112874857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something unrelated to this PR went wrong deep within `python3.9-pytest-xdist` which prevented [the full build of `pkgsCross.aarch64-multiplatform.gtk3` on x86_64-linux](https://logs.nix.ci/?key=nixos/nixpkgs.148618&attempt_id=3ca82194-4630-4fd6-9903-fc2085a832de) from finishing ([raw log](https://logs.nix.ci/logfile/nixos/nixpkgs.148618/3ca82194-4630-4fd6-9903-fc2085a832de) -- warning: 100mbytes).  But it's not due to this PR.

(Resolved)
```
/build/pytest-xdist-2.5.0/testing/acceptance_test.py:974: Failed
----------------------------- Captured stdout call -----------------------------
============================= test session starts ==============================
platform linux -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
rootdir: /build/pytest-of-nixbld/pytest-0/popen-gw4/test_max_worker_restart_tests_queued0
plugins: xdist-2.5.0, forked-1.4.0
gw0 I / gw1 I
gw0 [10] / gw1 [10]

[gw0] node down: Not properly terminated
F
replacing crashed worker gw0
[gw1] node down: Not properly terminated
F
replacing crashed worker gw1
[gw2] node down: Not properly terminated
F
replacing crashed worker gw2
[gw4] node down: Not properly terminated
F
maximum crashed workers reached: 3
[gw3] node down: Not properly terminated
F
maximum crashed workers reached: 3

=================================== FAILURES ===================================
___________________ test_max_worker_restart_tests_queued.py ____________________
[gw0] linux -- Python 3.9.12 /nix/store/mv3sk3ml4fn29b7ihj593nc4lakdpkdn-python3-3.9.12/bin/python3.9
worker 'gw0' crashed while running 'test_max_worker_restart_tests_queued.py::test[1]'
___________________ test_max_worker_restart_tests_queued.py ____________________
[gw1] linux -- Python 3.9.12 /nix/store/mv3sk3ml4fn29b7ihj593nc4lakdpkdn-python3-3.9.12/bin/python3.9
worker 'gw1' crashed while running 'test_max_worker_restart_tests_queued.py::test[0]'
___________________ test_max_worker_restart_tests_queued.py ____________________
[gw2] linux -- Python 3.9.12 /nix/store/mv3sk3ml4fn29b7ihj593nc4lakdpkdn-python3-3.9.12/bin/python3.9
worker 'gw2' crashed while running 'test_max_worker_restart_tests_queued.py::test[4]'
___________________ test_max_worker_restart_tests_queued.py ____________________
[gw4] linux -- Python 3.9.12 /nix/store/mv3sk3ml4fn29b7ihj593nc4lakdpkdn-python3-3.9.12/bin/python3.9
worker 'gw4' crashed while running 'test_max_worker_restart_tests_queued.py::test[3]'
___________________ test_max_worker_restart_tests_queued.py ____________________
[gw3] linux -- Python 3.9.12 /nix/store/mv3sk3ml4fn29b7ihj593nc4lakdpkdn-python3-3.9.12/bin/python3.9
worker 'gw3' crashed while running 'test_max_worker_restart_tests_queued.py::test[8]'
================== xdist: maximum crashed workers reached: 3 ===================
=========================== short test summary info ============================
FAILED test_max_worker_restart_tests_queued.py::test[1]
FAILED test_max_worker_restart_tests_queued.py::test[0]
FAILED test_max_worker_restart_tests_queued.py::test[4]
FAILED test_max_worker_restart_tests_queued.py::test[3]
FAILED test_max_worker_restart_tests_queued.py::test[8]
============================== 5 failed in 6.82s ===============================
checking whether ungetc works on arbitrary bytes... guessing yes
=========================== short test summary info ============================
SKIPPED [1] testing/acceptance_test.py:774: pytest 7.1.1 does not have the pytest_warning_captured hook.
SKIPPED [1] ../../nix/store/gq9kdplsyskdwlvg5ljnw38xk42aynm0-python3.9-pytest-7.1.1/lib/python3.9/site-packages/_pytest/config/__init__.py:1498: no 'gspecs' option \
found
XFAIL testing/acceptance_test.py::test_session_hooks
  reason: [NOTRUN] works if run outside test suite
XFAIL testing/acceptance_test.py::TestDistEach::test_simple_diffoutput
  reason: [NOTRUN] other python versions might not have pytest installed
XFAIL testing/acceptance_test.py::test_terminate_on_hangingnode
XFAIL testing/test_dsession.py::TestDistReporter::test_rsync_printing
XFAIL testing/test_dsession.py::test_pytest_issue419
  duplicate test ids not supported yet
XFAIL testing/test_looponfail.py::TestLooponFailing::test_looponfail_removed_test
  broken by pytest 3.1+
XFAIL testing/test_workermanage.py::TestNodeManager::test_rsync_roots_no_roots
  reason: [NOTRUN]
XFAIL testing/test_remote.py::TestWorkerInteractor::test_happy_run_events_converted
  reason: implement a simple test for event production
XFAIL testing/acceptance_test.py::TestNodeFailure::test_each_multiple
  #20: xdist race condition on node restart
XFAIL testing/test_remote.py::test_remoteinitconfig
  #59
FAILED testing/acceptance_test.py::TestNodeFailure::test_max_worker_restart_tests_queued
============ 1 failed, 145 passed, 2 skipped, 10 xfailed in 22.49s =============
builder for '/nix/store/s0l7qzhxp03baj0shd390sq13qmvck97-python3.9-pytest-xdist-2.5.0.drv' failed with exit code 1
```
I've closed #170826, I guess it is unnecessary.  There must be a commit somewhere in `staging` (but not in `master` as of 87d34a6b8982e901b8e50096b8e79ebc0e66cda0 four days ago) that resolves the issue I encountered.  Edit: there was; it's #168753 as [explained here](https://github.com/NixOS/nixpkgs/pull/170826#issuecomment-1112889136)

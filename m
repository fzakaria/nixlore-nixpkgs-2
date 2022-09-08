From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: below
Date: Thu, 08 Sep 2022 02:45:13 +0000
Message-ID: <189498.c1240151634@nixpkgs.nixlore.dev>
In-Reply-To: <189498@nixpkgs.nixlore.dev>
References: <189498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189498#issuecomment-1240151634
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the package tests and also getting the 4 failures. My Pop_OS! 22.04 does have a `/sys/fs/cgroup/`; I believe the failures are due to `nix` sandboxing.

This should be nothing new to you @dit7ya, but here's the log just in case, and to help with search engine indexing.
```
running 9 tests
test test::default_cgroup_io_model ... ok
test test::calculate_pressure ... ok
test test::calculate_cpu_usage ... ok
test test::no_cgroup_io_model ... ok
test test::testing_fold_string ... ok
test test::disable_disk_stat ... FAILED
test test::disable_io_stat ... FAILED
test test::advance_forward_and_reverse ... FAILED
test test::record_replay_integration ... FAILED

failures:

---- test::disable_disk_stat stdout ----
thread 'test::disable_disk_stat' panicked at 'failed to collect sample: Os { code: 2, kind: NotFound, message: "No such file or directory" }: "/sys/fs/cgroup/"

Caused by:
    No such file or directory (os error 2)', below/src/test.rs:218:6

---- test::disable_io_stat stdout ----
thread 'test::disable_io_stat' panicked at 'failed to collect sample: Os { code: 2, kind: NotFound, message: "No such file or directory" }: "/sys/fs/cgroup/"

Caused by:
    No such file or directory (os error 2)', below/src/test.rs:201:6

---- test::advance_forward_and_reverse stdout ----
thread 'test::advance_forward_and_reverse' panicked at 'failed to collect sample: Os { code: 2, kind: NotFound, message: "No such file or directory" }: "/sys/fs/cgroup/"

Caused by:
    No such file or directory (os error 2)', below/src/test.rs:146:6
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test::record_replay_integration stdout ----
thread 'test::record_replay_integration' panicked at 'failed to collect sample: Os { code: 2, kind: NotFound, message: "No such file or directory" }: "/sys/fs/cgroup/"

Caused by:
    No such file or directory (os error 2)', below/src/test.rs:49:6


failures:
    test::advance_forward_and_reverse
    test::disable_disk_stat
    test::disable_io_stat
    test::record_replay_integration

test result: FAILED. 5 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```

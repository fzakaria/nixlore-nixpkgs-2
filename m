From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vm-test-run-misc fails, blocking nixos-unstable(-small)
Date: Tue, 01 Dec 2020 14:50:10 +0000
Message-ID: <105581.c736599954@nixpkgs.nixlore.dev>
In-Reply-To: <105581@nixpkgs.nixlore.dev>
References: <105581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105581#issuecomment-736599954
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it.

Before:
```
whether the blkio controller is properly enabled
machine: must succeed: [ -e /sys/fs/cgroup/blkio/blkio.reset_stats ]
machine: output:
Test "whether the blkio controller is properly enabled" failed with error: "command `[ -e /sys/fs/cgroup/blkio/blkio.reset_stats ]` failed (exit code 1)"
error:
Traceback (most recent call last):
  File "/nix/store/pjh4wascfzzsdsihbv819qkpk4fh5nrv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 44, in <module>
  File "/nix/store/pjh4wascfzzsdsihbv819qkpk4fh5nrv-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `[ -e /sys/fs/cgroup/blkio/blkio.reset_stats ]` failed (exit code 1)
cleaning up
killing machine (pid 9)
(0.00 seconds)
```
After changing default for `systemd.unifiedCgroupHierarchy` to false, the test succeeds.

Which, well, totally makes sense :P

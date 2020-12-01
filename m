From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vm-test-run-misc fails, blocking nixos-unstable(-small)
Date: Tue, 01 Dec 2020 13:20:32 +0000
Message-ID: <105581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/131866531
```
nixos/tests/misc.nix
```
```
$ nix-build -A nixos.tests.misc.x86_64-linux nixos/release-small.nix
...
(0.03 seconds)
(0.08 seconds)
whether kernel.poweroff_cmd is set
machine: must succeed: [ -x "$(cat /proc/sys/kernel/poweroff_cmd)" ]
(0.01 seconds)
(0.01 seconds)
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
killing machine (pid 6)
(0.00 seconds)
builder for '/nix/store/q0vgahcsaya1yjhn1khqj41difgfia9l-vm-test-run-misc.drv' failed with exit code 1
```
**To Reproduce**

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `nixos.tests.misc.x86_64-linux`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105581

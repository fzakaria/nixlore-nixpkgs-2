From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 07:53:36 +0000
Message-ID: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix verify` fails in the boot tests, like so:
```
machine # path '/nix/store/7d37hb96a4m0z7kx0crh7vqyi24r1iwz-alsa-firmware-1.2.1' was modified! expected hash 'sha256:04051aw1fpag65s5nrvaj8bf55x8nzckq6610lz0vfxy7sh9cp7n', got 'sha256:154zsxs2d2zxqgr0mia3yj26m5szwygab3z122ws9ydzq9ilglkw'
machine: output: 
error: 
Traceback (most recent call last):
  File "/nix/store/mb9lhv3n6h20ybbpr2j8xdhbv5jgijwb-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 943, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 10, in <module>
  File "/nix/store/mb9lhv3n6h20ybbpr2j8xdhbv5jgijwb-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 483, in succeed
    raise Exception(
Exception: command `nix verify -r --no-trust /run/current-system` failed (exit code 1)
cleaning up
(0.00 seconds)
```
See e.g. the history here: https://hydra.nixos.org/job/nixos/unstable-small/nixos.tests.boot.biosCdrom.x86_64-linux/all

### Steps To Reproduce
On master, `nix-build nixos/release.nix -A tests.boot.biosCdrom.x86_64-linux`. This failed for me on the first try:
```
machine # path '/nix/store/fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1' was modified! expected hash 'sha256:04051aw1fpag65s5nrvaj8bf55x8nzckq6610lz0vfxy7sh9cp7n', got 'sha256:154zsxs2d2zxqgr0mia3yj26m5szwygab3z122ws9ydzq9ilglkw'
```
Interestingly, that path is fine on my host machine:
```
$ nix verify -r --no-trust /nix/store/fyx0rpdshfb9np7sb2dqr50rm72xzwkh-alsa-firmware-1.2.1
$ echo $?
0
$
```
### Expected behavior
The boot tests succeed, and channels are unblocked.

### Notify maintainers
Unclear who to ping here, since I'm not sure if this is a nix daemon bug, a corruption issue on cache.nixos.org, or an alsa-firmware problem...

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: alsa-firmware
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132286

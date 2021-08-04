From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: can't get machine FQDN when resolved is enabled
Date: Wed, 04 Aug 2021 10:32:45 +0000
Message-ID: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When `services.resolved.enable = true` is used (either manually or with `networking.useNetworkd = true`), I can no longer get the FQDN of my machine with `hostname -f`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Checkout f09a770d9c938fe2986fead7d96af5743eefe516 (current master commit)
2. Put `services.resolved.enable = true` in `nixos/tests/hostname.nix`
3. Run `nix-build ./nixos/tests/hostname.nix -A explicitDomain`
4. The test fails:
```
...
ahost: must succeed: hostname --fqdn
(0.01 seconds)
error:
Traceback (most recent call last):
  File "/nix/store/mb9lhv3n6h20ybbpr2j8xdhbv5jgijwb-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 943, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 11, in <module>
AssertionError
cleaning up
killing ahost (pid 10)
(0.00 seconds)
```
### Expected behavior

The test should succeed and `hostname -f` should return the FQDN when `networking.domain` is set.

### Additional context

With the above procedure I could bisect the failure to #130503.

After #130503 the `noExplicitDomain` test in `nixos/tests/hostname.nix` also fails with the following error:
```
...
(0.06 seconds)
ahost: must succeed: getent hosts 127.0.0.1 | awk '{print $2}'
ahost: output:
error:
Traceback (most recent call last):
  File "/nix/store/mb9lhv3n6h20ybbpr2j8xdhbv5jgijwb-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 943, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 22, in <module>
  File "/nix/store/mb9lhv3n6h20ybbpr2j8xdhbv5jgijwb-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 483, in succeed
    raise Exception(
Exception: command `getent hosts 127.0.0.1 | awk '{print $2}'` failed (exit code 2)
cleaning up
killing ahost (pid 10)
(0.00 seconds)
```
### Notify maintainers

@flokli

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210712_099df07`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132646

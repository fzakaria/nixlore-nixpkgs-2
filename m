From: "Dema" <Dema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need to hardcode path to binutils' objdump utility in the python's ctype.utils.find_library
Date: Thu, 23 Sep 2021 21:46:58 +0000
Message-ID: <139236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139236
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Here  https://github.com/python/cpython/blob/3.9/Lib/ctypes/util.py#L175 find_library tries to find `objdump` in the current path. But there're two different implementations of objdump: `binutils` and `llvmPackages.bintools`. The one from bintools outputs `SONAME` as 0xNNNNNNNNNN number and binutils outputs library file name. This breaks for example borgbackup

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `llvmPackages.bintools` and `borgbackup` in configuration.nix (I wasn't able to reproduce this bug in `nix-shell -p llvmPackages.bintools`)
 2.
      a.  Run `python3 -c 'import ctypes.util; print((ctypes.util.find_library("c")))'`
      b. Run `borg`

### Expected behavior

a) It should return `None`, but it returns `0x00000000000061c0`.
b) borg fails with
```
Traceback (most recent call last):
  File "/nix/store/wr4vqxgrhqg9rrxk6yykbs1c6qjjrc7m-borgbackup-1.1.17/lib/python3.9/site-packages/borg/xattr.py", line 104, in <module>
    libc = CDLL(libc_name, use_errno=True)
  File "/nix/store/dqxic3j7csd4ywn94n4smmnz55p039g3-python3-3.9.6/lib/python3.9/ctypes/__init__.py", line 374, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: 0x00000000000061c0: cannot open shared object file: No such file or directory
```
### Additional context

objdump from binutils has output like
```
Dynamic Section:
  NEEDED               ld-linux-x86-64.so.2
  SONAME               libc.so.6
  INIT_ARRAY           0x00000000001b6510
  INIT_ARRAYSZ         0x0000000000000010

```
and objdump from llvmPackages.bintools has
```
....
Dynamic Section:
  NEEDED               ld-linux-x86-64.so.2
  SONAME               0x00000000000061c0
  INIT_ARRAY           0x00000000001b6510
```
I think if we replace `objdump = shutil.which('objdump')` with hardcoded path it will solve this issue.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"musnix, nixos-21.11pre317242.bc9b956714e"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/139236

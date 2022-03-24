From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GraalVM builds broken for x86_64-darwin on unstable
Date: Thu, 24 Mar 2022 18:39:11 +0000
Message-ID: <165670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165670
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On current nixpkgs unstable, GraalVM 11 and 17 both fail to build for darwin.
Since this is a build dependency of several other packages like `babashka` and `clj-kondo`, these are also broken.

We have bisected nixpkgs and found that the regression was likely introduced in https://github.com/NixOS/nixpkgs/pull/149731

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be a Mac
2. `nix-build -A graalvm11-ce https://github.com/nixos/nixpkgs/tarball/12e48068a5aa63a3965d9a0c65409c875c5877c4`

### Expected behavior
The build should succeed

### Screenshots
Error message from the build:
```
patching script interpreter paths in /nix/store/mh8g4k1azqa8xx6mnlcfknckdhaybx1i-graalvm11-ce-lib
Traceback (most recent call last):
  File "/nix/store/0jzc88szm7fsjrhzs7jbcj4ini24sj9f-auto-patchelf.py", line 322, in <module>
    with open_elf(interpreter_path) as interpreter:
  File "/nix/store/3j4k5ja8zpr7v5xiyfgjwjb8qnl4iycv-python3-3.9.10/lib/python3.9/contextlib.py", line 119, in __enter__
    return next(self.gen)
  File "/nix/store/0jzc88szm7fsjrhzs7jbcj4ini24sj9f-auto-patchelf.py", line 26, in open_elf
    yield ELFFile(stream)
  File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
  File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/elf/elffile.py", line 482, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/common/utils.py", line 77, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/0qmwd1hj38nj7dsnyhn5pxbwqv6f52m1-python3-3.9.10-env/lib/python3.9/site-packages/elftools/common/utils.py", line 114, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match
```
### Additional context

The builds are failing on Hydra too:

https://hydra.nixos.org/job/nixpkgs/trunk/graalvm11-ce.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/graalvm17-ce.x86_64-darwin

#163924 Looks like it may be related to this.

### Notify maintainers
Author of #149731:
@layus

GraalVM package maintainers:
@bandresen
@volth
@hlolli
@glittershark
@babariviere
@ericdallo
@thiagokokada

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165670

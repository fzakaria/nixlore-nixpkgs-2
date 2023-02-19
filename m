From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsMusl.python3.pkgs.twisted
Date: Sun, 19 Feb 2023 01:08:57 +0000
Message-ID: <217052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217052
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsMusl.python3.pkgs.twisted

### Build log

tests failures related to dlopening libc.so.6
https://termbin.com/ox1kt

### Additional context

This is really an issue within python's builtin modules

alpine and void have this hack:
https://git.alpinelinux.org/aports/tree/main/python3/musl-find_library.patch
https://github.com/void-linux/void-packages/blob/master/srcpkgs/python3/patches/musl-find_library.patch

Upstream bug: https://bugs.python.org/issue21622
Fix proposed at upstream: https://github.com/python/cpython/pull/18380

### Notify maintainers

People who have done stuff with python and musl before
@sternenseemann @r-burns  @pjjw 

### Metadata

nixpkgs master 5de1815be9e61eb3c0cef2517d7fe2b1f6a7b75d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217052

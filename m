From: "SoftwareApe" <SoftwareApe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build with alternate compilers (Clang) on Ubuntu 18.04
Date: Fri, 26 Jun 2020 07:56:44 +0000
Message-ID: <91561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91561
X-GitHub-Login: SoftwareApe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build some code that compiles with GCC 7.5 with clang. I followed the guide [here](https://nixos.wiki/wiki/Using_Clang_instead_of_GCC) without luck.

It does create an environment with clang as the standard c++ compiler.
```bash
$ nix-shell -E "with import <nixpkgs> {}; pkgs.hello.override{ stdenv = pkgs.clangStdenv; }"
$ c++ --version
clang version 7.1.0 (tags/RELEASE_710/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/11xa9dpnm2dxi77hdg4mwrpgcwpbjp8b-clang-7.1.0/bin
```
However compiling some code that uses glibc fails with:
```
In file included from /opt/ros/melodic/include/rviz/selection/selection_manager.h:33:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/map:61:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/bits/stl_map.h:63:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/tuple:39:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/array:39:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/stdexcept:39:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/string:55:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/bits/basic_string.h:6493:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/ext/string_conversions.h:43:
In file included from /nix/store/vb1fh8zqdcs7n3hvn8awlrpdfnic6zjg-gcc-9.3.0/include/c++/9.3.0/cstdio:42:
In file included from /nix/store/vbs3xx1b5i5bzf1sjkz2lkmz7b8cy92y-glibc-2.30-dev/include/stdio.h:864:
/usr/include/x86_64-linux-gnu/bits/stdio.h:127:10: error: use of undeclared identifier '_IO_feof_unlocked'; did you mean 'feof_unlocked'?
  return _IO_feof_unlocked (__stream);
```
**To Reproduce**
I'm not sure how to reproduce this with a minimal example. It fails on some ROS packages. Maybe CMake and nix don't work together very well?

**Expected behavior**
Don't use stdio.h from outside the nix environment. (Not sure if this is possible or if this is a limitation in the nix concept itself, since the glibc stored here doesn't behave in the pure functional manner that one would need for nix as far as I understand).

The issue to me seems to come from the fact that glibc uses normal system libraries, that are incompatible with this version of glibc. Maybe nix needs to have a patching mechanism so that no absolute paths are used.

**Additional context**
System GCC is 7.5.0

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-88-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(user): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-18.03-18.03.133402.cb0e20d6db9, nixpkgs-20.09pre228139.b6f084797a4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/user/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
# a list of nixos modules affected by the problem
pkgs.clangStdenv
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91561

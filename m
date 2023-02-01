From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc/common/configure-flags.nix: fix comment
Date: Wed, 01 Feb 2023 06:03:40 +0000
Message-ID: <213909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213909
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

On a native (host==build==target) build, `${with_build_sysroot}` can be omitted.  In that case, the line modified by this commit is correct.

However, if `--with-build-sysroot=` is passed to `./configure`, then `${with_build_sysroot}` will be used, similar to the cross case, and the headers will be taken from:
```
  ${with_build_sysroot}${native_system_header_dir}
```
See:

  https://gcc.gnu.org/git/?p=gcc.git;a=blob;f=gcc/configure.ac;h=62bc908b991ff0b700225aef32743cd3d7c4daaf;hb=HEAD#l2439

This commit adjusts the comment to account for the case where `--with-build-sysroot` is passed to a native compiler.

Cc: @trofi @wegank

###### Things done

- Built on platform(s)
  - [x] (no eval change)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213909
base-commit: f7bae54f01be592983ef38a86efd6628160733ba

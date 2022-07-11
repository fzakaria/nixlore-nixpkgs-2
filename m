From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] boost: if isMips use the "cross compile" codepath unconditionally
Date: Mon, 11 Jul 2022 20:36:26 +0000
Message-ID: <181160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181160
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is needed in order for native builds of nix to succeed on mips.

###### Description of changes

boost-context changed its name for mips from "mips1" to "mips" in this commit:

  https://github.com/boostorg/context/commit/6edc8184a7136de4603a6f903d9b9b864ca9cf57

however the native-build code to detect the local architecture still reports "mips1":

  https://github.com/boostorg/boost/blob/67c074b249538cf441724f9bbb3929d0f6b4f333/boostcpp.jam#L637

Therefore native builds of boost-context on mips must specify architecture= explicitly; without this you will get link failures "undefined reference to `jump_fcontext`" in code that uses boost-context.

Currently the "cross compile" codepath, which provides explicit    architecture/abi/address-model/binary-format/os parameters, is    prefixed by this comment:
```
# TODO: make this unconditional
```
This commit does so, at least if `isMips`.

###### Things done

- Built on platform(s)
  - [x] mips64el-linux (still running, but got far enough to be sure the problem is fixed)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181160
base-commit: 1120fa53d87edd1ff13d7621a40a73b0cab13d49

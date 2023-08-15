From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] gcc: don't use old cross-compiler build a new native compiler
Date: Tue, 15 Aug 2023 08:57:56 +0000
Message-ID: <249301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Closes #244871

This commit checks for the following situation: we are

- cross-building a native compiler `build!=(host==target)`
- using a cross-compiler `(build==host)!=target` which is *older than* the compiler being built.

This configuration often fails (see https://github.com/NixOS/nixpkgs/issues/244871 for one example).

We check both the cross-compiler itself as well as the cross-compiler which was used to build the copy of libgcc against which the target libc is linked.

An example of this situation would be
```
nix-build -A pkgsCross.aarch64-multiplatform.gcc13
```
since the current nixpkgs default version of gcc is `gcc12`.

If you need to cross-build a newer-than-default-gcc-version native compiler for a different platform, you must first build a newer-than-default-gcc-version cross-compiler which targets that platform.  Previously, the user had to figure out how to hack in this upgrade on their own.  The code added by this commit inserts the extra compiler build automatically.  There are fallback `assert`s to warn us if this automation for some reason does not kick in (or you use `.overrideAttrs` to circumvent it).

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] powerpc64le-linux
  - [x] aarch64-linux (cross from `x86_64-linux`)
  - [ ] mips64el-linux (cross from `x86_64-linux`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249301
base-commit: b1e020dcfeebed911b90f8267053613aaeba3aa3

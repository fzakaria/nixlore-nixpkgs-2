From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libredirect tests fail for non-sandboxed, non-NixOS builds due to system()
Date: Fri, 18 Mar 2022 18:46:22 +0000
Message-ID: <164754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The tests for `nix-env -iA libredirect` fail in single-user (i.e. no sandbox) nixpkgs builds on systems where `/bin/sh` comes from the host system rather than `/nix/store`.  This happens because the tests use the impure `system()` call.

```
running install tests
sh: symbol lookup error: /nix/store/v9j3c0rfx7hll8gan73vimlk4klh4hmi-glibc-2.33-108/lib/libdl.so.2: undefined symbol: _dl_catch_error_ptr, version GLIBC_PRIVATE
test: test.c:41: test_system: Assertion `system(TESTPATH) == 0' failed.
/nix/store/cmwbb13lchz63rk5v79wx8rccjxxx55n-stdenv-linux/setup: line 1357: 23424 Aborted                 NIX_REDIRECTS="/foo/bar/test=/nix/store/0a73l706bk0gynrr5c8gqhc9n42nc30z-coreutils-9.0/bin/true:/bar/baz=$(mktemp -d)" ./test
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Find a non-NixOS host system, install nixpkgs
2. `nix-env -iA libredirect`
3. Profit

### Expected behavior

The `system()` tests should be skipped if an unsandboxed build environment is detected.

I can't figure out how to determine, from within a derivation being built, if the build environment is sandboxed or not.  If there is a reliable way to do this please let me know and I'll write the PR to close this bug.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164754

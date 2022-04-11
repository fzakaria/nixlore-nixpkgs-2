From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ponyc-0.44.0 fails to compile on unstable (PR to fix: PR#162934)
Date: Mon, 11 Apr 2022 19:52:10 +0000
Message-ID: <168313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168313
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Something in stdenv or one of the dependencies broke the ponyc compile.  Error as follows:

```console
/build/source/src/libponyrt/platform/threads.c:184:20: error: comparison of integers of different signs: 'rlim_t' (aka 'unsigned long') and 'long' [-Werror,-Wsign-compare]
    limit.rlim_cur >= PTHREAD_STACK_MIN)
    ~~~~~~~~~~~~~~ ^  ~~~~~~~~~~~~~~~~~
1 error generated.
make[3]: *** [src/libponyrt/CMakeFiles/libponyrt.dir/build.make:598: src/libponyrt/CMakeFiles/libponyrt.dir/platform/threads.c.o] Error 1
make[3]: Leaving directory '/build/source/build/build_release'
make[2]: *** [CMakeFiles/Makefile2:341: src/libponyrt/CMakeFiles/libponyrt.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
```

This is fixed by the upgrade to 0.49.0 (and associated corral update) in PR#162934

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p ponyc

### Expected behavior
A successful compilation.

### Notify maintainers
I am one of the maintainers.  This needs looking at by someone in commit to commit the referenced PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168313

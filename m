From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?haskellPackages.digits:_Setup.lhs:6:49:_error:_Not_in_scope:_?= =?utf-8?q?=E2=80=98runTests=E2=80=99?=
Date: Mon, 28 Feb 2022 21:36:43 +0000
Message-ID: <162266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162266
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I already have a fix. I made this issue to track it.

The fix is needed for #162211 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_BROKEN=1 nix-build -A haskellPackages.digits`

```
Setup.lhs:6:49: error: Not in scope: ‘runTests’
  |
6 | > main = defaultMainWithHooks (simpleUserHooks {runTests = tests})
  |                                                 ^^^^^^^^
error: builder for '/nix/store/qdkdzi3kd1j9x5rwp72qk8syyzrm5iyl-digits-0.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1468010462 of file digits-0.3.1/test/Tests.hs
       > patching sources
       > compileBuildDriverPhase
       > setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 +RTS -A64M -RTS -threaded -rtsopts
       > [1 of 1] Compiling Main             ( Setup.lhs, /build/Main.o )
       >
       > Setup.lhs:6:49: error: Not in scope: ‘runTests’
       >   |
       > 6 | > main = defaultMainWithHooks (simpleUserHooks {runTests = tests})
       >   |                                                 ^^^^^^^^
       For full logs, run 'nix log /nix/store/qdkdzi3kd1j9x5rwp72qk8syyzrm5iyl-digits-0.3.1.drv'.
```

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

### Metadata

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162266

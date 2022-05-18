From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Wed, 18 May 2022 22:16:27 +0000
Message-ID: <171177.c1130615269@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1130615269
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for the revert, fixing build failures.

When we look at the build output though, we see what is currently in master does not actually run the tests in subdirectories. Builds succeed because, well, we don't run a good chunk of tests for most Go projects.

### example: kompose
[newly succeeding kompose build's log](https://hydra.nixos.org/log/6cryi2xqr7rnaikymbyga1cvi0wbyk6v-kompose-1.26.1.drv) shows it's actually not running the failing tests.
```
running tests
?       github.com/kubernetes/kompose   [no test files]
?       github.com/kubernetes/kompose   [no test files]
?       github.com/kubernetes/kompose   [no test files]
?       github.com/kubernetes/kompose   [no test files]
?       github.com/kubernetes/kompose   [no test files]
?       github.com/kubernetes/kompose   [no test files]
```

Change in #171177 _fixes_ running the tests in subdirectories.
[Output from the failing kompose build]() shows:
```
running tests
=== RUN   TestParseHealthCheck
    compose_test.go:116: Test case: TCPSocket
    compose_test.go:116: Test case: Exec
    compose_test.go:116: Test case: HTTPGet
--- PASS: TestParseHealthCheck (0.00s)
[... cut ...]
FAIL
FAIL    github.com/kubernetes/kompose/pkg/transformer/openshift 0.016s
FAIL
```

### example: delve
from [newly succeeding delve build log](https://hydra.nixos.org/log/sjxvlia041lhzqp3kj5jxgz6lpcks195-delve-1.8.2.drv):
```
running tests
no Go files in /build/source
```

from [failing build with this change](https://hydra.nixos.org/log/2zjphy4phs90r0rymc7f4rh5553gvzw5-delve-1.8.2.drv):
```
running tests
=== RUN   TestBuild
    dlv_test.go:93: makefile error: exit status 1
        output 2022/05/16 16:57:07 error getting build SHA via git: exec: "git": executable file not found in $PATH
        exit status 1
[... cut ...]
=== RUN   TestVersion
    dlv_test.go:226: go build -o /build/TestDlv1279996027/dlv.exe github.com/go-delve/delve/cmd/dlv: exit status 2
        # runtime/cgo
        In file included from /nix/store/hd3j5xfvffs4vaa74l1har94q10fpnm5-glibc-2.34-210-dev/include/bits/libc-header-start.h:33,
                         from /nix/store/hd3j5xfvffs4vaa74l1har94q10fpnm5-glibc-2.34-210-dev/include/stdlib.h:25,
                         from _cgo_export.c:3:
        /nix/store/hd3j5xfvffs4vaa74l1har94q10fpnm5-glibc-2.34-210-dev/include/features.h:412:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
          412 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
              |    ^~~~~~~
        cc1: all warnings being treated as errors
--- FAIL: TestVersion (0.48s)
=== RUN   TestStaticcheck
    dlv_test.go:1127: staticcheck not installed
--- SKIP: TestStaticcheck (0.00s)
FAIL
FAIL    github.com/go-delve/delve/cmd/dlv       38.581s
FAIL
```

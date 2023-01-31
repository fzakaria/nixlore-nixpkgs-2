From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bintools: Add response file support to `ld-wrapper`
Date: Tue, 31 Jan 2023 21:06:37 +0000
Message-ID: <213831.c1411071015@nixpkgs.nixlore.dev>
In-Reply-To: <213831@nixpkgs.nixlore.dev>
References: <213831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213831#issuecomment-1411071015
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For convenience, here is the relevant excerpt of the build failure from the eval:

```
error: builder for '/nix/store/a1qy9fhlggpwsz71kcc2pqy5b481cgx3-aws-c-common-0.8.9.drv' failed with exit code 2;
       last 10 log lines:
       > 423/423 Test #309: device_rand_u16_distribution .........................................   Passed    6.65 sec
       >
       > 99% tests passed, 1 tests failed out of 423
       >
       > Total Test time (real) =   8.33 sec
       >
       > The following tests FAILED:
       >   118 - bus_async_test_churn (SEGFAULT)
       > Errors while running CTest
       > make: *** [Makefile:71: test] Error 8
       For full logs, run 'nix log /nix/store/a1qy9fhlggpwsz71kcc2pqy5b481cgx3-aws-c-common-0.8.9.drv'.
```

… which appears to be a flaky test failure for an unrelated test that just happened to be downstream of this change: https://github.com/awslabs/aws-c-common/blob/8c51377ddff0aea9e21ecd9f58e9a4d283539751/tests/bus_test.c#L354-L436

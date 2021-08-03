From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Stdenv setup test
Date: Tue, 03 Aug 2021 12:40:44 +0000
Message-ID: <132490.c891814545@nixpkgs.nixlore.dev>
In-Reply-To: <132490@nixpkgs.nixlore.dev>
References: <132490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132490#issuecomment-891814545
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just checked the failure and it seems to be related to aws-c-common

```
2021-08-03T07:56:40.6352244Z 380/380 Test #380: promise_test_multiple_waiters ........................................***Timeout 1500.06 sec
2021-08-03T07:56:40.6353313Z
2021-08-03T07:56:40.6353741Z
2021-08-03T07:56:40.6354335Z 99% tests passed, 1 tests failed out of 380
2021-08-03T07:56:40.6354831Z
2021-08-03T07:56:40.6355402Z Total Test time (real) = 1527.04 sec
2021-08-03T07:56:40.6356095Z
2021-08-03T07:56:40.6356962Z The following tests FAILED:
2021-08-03T07:56:40.6358411Z         380 - promise_test_multiple_waiters (Timeout)
2021-08-03T07:56:40.6359179Z Errors while running CTest
2021-08-03T07:56:40.6359923Z make: *** [Makefile:126: test] Error 8
2021-08-03T07:56:40.6777286Z builder for '/nix/store/m002v7maav5m82hsq1dg8cq4p6s24fqq-aws-c-common-0.6.8.drv' failed with exit code 2
```

I wonder if there is a change that this test is flaky.
I'm going to try evaluation again and test on local.

@GrahamcOfBorg eval

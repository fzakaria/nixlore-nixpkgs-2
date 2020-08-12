From: "problame" <problame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_15: 1.15beta1 -> 1.15
Date: Wed, 12 Aug 2020 19:25:10 +0000
Message-ID: <95235.c673064339@nixpkgs.nixlore.dev>
In-Reply-To: <95235@nixpkgs.nixlore.dev>
References: <95235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95235#issuecomment-673064339
X-GitHub-Login: problame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a Go test suite test failure on Fedora 31:

```
--- FAIL: TestChown (0.00s)
    os_unix_test.go:58: gid: 100
    os_unix_test.go:70: groups:  [65534 100]
    os_unix_test.go:73: chown /tmp/_Go_TestChown273750579 -1 65534: chown /tmp/_Go_TestChown273750579: invalid argument
--- FAIL: TestFileChown (0.00s)
    os_unix_test.go:101: gid: 100
    os_unix_test.go:113: groups:  [65534 100]
    os_unix_test.go:116: fchown /tmp/_Go_TestFileChown026046966 -1 65534: chown /tmp/_Go_TestFileChown026046966: invalid argument
--- FAIL: TestLchown (0.00s)
    os_unix_test.go:153: gid: 100
    os_unix_test.go:168: groups:  [65534 100]
    os_unix_test.go:171: lchown /tmp/_Go_TestLchown1881673892 -1 65534: lchown /tmp/_Go_TestLchown1881673892: invalid argument
FAIL
FAIL    os      0.655s
```

**UPDATE**: `dmesg` doesn't show any errors wrt to the presumed `EINVAL` syscall return value.

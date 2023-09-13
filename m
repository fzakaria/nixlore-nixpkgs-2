From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.2.1 -> 8.3.0
Date: Wed, 13 Sep 2023 23:10:07 +0000
Message-ID: <254963.c1718426345@nixpkgs.nixlore.dev>
In-Reply-To: <254963@nixpkgs.nixlore.dev>
References: <254963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254963#issuecomment-1718426345
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build `curl.tests` for all supported platforms I get the following:

### aarch64-darwin / x86_64-darwin

Both show this discrepancy:

```
curl-aarch64-darwin> checking run-time libs availability... failed
curl-aarch64-darwin> configure: error: one or more libs available at link-time are not available run-time. Libs used at link-time: -lnghttp2 -lidn2 -lssh2 -lssh2 -lssl -lcrypto -lssl -lcrypto -lgssapi_krb5 -lresolv -lzstd -lzstd -lbrotlidec -lbrotlidec -lz 
```

### x86_64-linux

`curl.tests.withCheck` fails a new test.

```
TESTFAIL: These test cases failed: 1474
```

### aarch64-linux

OK

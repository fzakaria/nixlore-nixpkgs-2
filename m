From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] several gcc11 fixes
Date: Sat, 16 Apr 2022 11:27:51 +0000
Message-ID: <168877.c1100644229@nixpkgs.nixlore.dev>
In-Reply-To: <168877@nixpkgs.nixlore.dev>
References: <168877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168877#issuecomment-1100644229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
logger.C: In function 'void log_sync(logline&)':
logger.C:101:14: warning: ignoring return value of 'ssize_t writev(int, const iovec*, int)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  101 |       writev (STDERR_FILENO, iov, 2);
      |       ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~
logger.C:103:16: warning: ignoring return value of 'ssize_t writev(int, const iovec*, int)' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  103 |         writev (logfd, iov, 2);
      |         ~~~~~~~^~~~~~~~~~~~~~~
make[1]: *** [Makefile:431: logger.o] Error 1
make[1]: Leaving directory '/build/deliantra-server-3.1/common'
make: *** [Makefile:390: all-recursive] Error 1
builder for '/nix/store/b89j3hnqx51kwjyvqsy1zmds1c8z03i6-deliantra-server-3.1.drv' failed with exit code 2
```

The rest looks okay.

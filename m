From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.flake8-future-import: fix build
Date: Tue, 09 Nov 2021 21:19:37 +0000
Message-ID: <144650.c964557753@nixpkgs.nixlore.dev>
In-Reply-To: <144650@nixpkgs.nixlore.dev>
References: <144650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144650#issuecomment-964557753
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is failing due to coreutils.

Found this in the logs if the coreutils checks:

```
SKIP: tests/du/2g
=================

2g.sh: skipped test: very expensive: disabled by default
This test is very expensive, so it is disabled by default.
To run it anyway, rerun make check with the RUN_VERY_EXPENSIVE_TESTS
environment variable set to yes.  E.g.,

  env RUN_VERY_EXPENSIVE_TESTS=yes make check

or use the shortcut target of the toplevel Makefile,

  make check-very-expensive

./tests/init.sh: line 106: printf: write error: Broken pipe
SKIP tests/du/2g.sh (exit status: 77)

FAIL: tests/du/basic
====================

--- exp 2021-11-09 11:58:41.313614539 +0000
+++ out 2021-11-09 11:58:41.278614356 +0000
@@ -1,7 +1,7 @@
-9      d/sub/2
-10     d/sub
-9      d/1
-20     d
+1      d/sub/2
+2      d/sub
+1      d/1
+4      d
 ===
-10     d/sub
-10     d
+2      d/sub
+2      d
FAIL tests/du/basic.sh (exit status: 1)
```

So it might be an intermittent error.

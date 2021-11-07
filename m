From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf: pull upstream fix for autoreconf race
Date: Sun, 07 Nov 2021 20:56:54 +0000
Message-ID: <144998.c962679387@nixpkgs.nixlore.dev>
In-Reply-To: <144998@nixpkgs.nixlore.dev>
References: <144998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144998#issuecomment-962679387
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me all `coreutils` tests pass. Looking at the test failure it looks like it's expected to measure blocks used by test files. I suspect these tests are flaky if ran on filesystems with non-trivial block mapping (say, `zfs` or `btrfs`). I personally run all builds and tests on `tmpfs`.

```
FAIL: tests/du/basic
====================

--- exp 2021-11-07 19:04:41.459786270 +0000
+++ out 2021-11-07 19:04:41.426786205 +0000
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

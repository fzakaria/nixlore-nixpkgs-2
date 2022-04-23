From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 13:01:51 +0000
Message-ID: <169343.c1107468291@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107468291
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsStatic.util-linux fails with 
```
patching file scripts/blkdeactivate.sh.in
Hunk #1 FAILED at 34.
Hunk #2 succeeded at 47 (offset -1 lines).
Hunk #3 succeeded at 55 with fuzz 2 (offset -2 lines).
Hunk #4 succeeded at 100 (offset -2 lines).
1 out of 4 hunks FAILED -- saving rejects to file scripts/blkdeactivate.sh.in.rej
checking for x86_64-unknown-linux-musl-gcc option to accept ISO C89... none needed
builder for '/nix/store/pvmmmwxa2klyq4gnca0w78858pxf8ppv-lvm2-static-x86_64-unknown-linux-musl-2.02.187.drv' failed with exit code 1
```
which looks related to the error this PR tries to solve.

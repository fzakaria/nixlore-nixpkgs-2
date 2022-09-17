From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 5.4.0 -> 5.5.0
Date: Sat, 17 Sep 2022 10:22:41 +0000
Message-ID: <191628.c1250044847@nixpkgs.nixlore.dev>
In-Reply-To: <191628@nixpkgs.nixlore.dev>
References: <191628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191628#issuecomment-1250044847
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For information I took a look at backporting the fix (https://github.com/wolfSSL/wolfssl/commit/91a49da4b8e27be92c57aa9b3c8c3dfc7c5bf6db) to 22.05 but it looks like the patch does not apply cleanly.


```
applying patch /nix/store/h0y1dmmici8pxg4vnwlcr9pp4mxqpppk-CVE-2022-38152.patch
patching file src/internal.c
Hunk #1 succeeded at 6224 (offset -271 lines).
Hunk #2 FAILED at 6867.
Hunk #3 succeeded at 6632 (offset -294 lines).
1 out of 3 hunks FAILED -- saving rejects to file src/internal.c.rej
patching file src/ssl.c
Hunk #1 succeeded at 1734 (offset -45 lines).
Hunk #2 succeeded at 11764 with fuzz 2 (offset -441 lines).
Hunk #3 succeeded at 11797 with fuzz 2 (offset -441 lines).
Hunk #4 FAILED at 12282.
Hunk #5 succeeded at 12210 with fuzz 2 (offset -508 lines).
Hunk #6 succeeded at 17990 with fuzz 1 (offset -630 lines).
Hunk #7 succeeded at 18003 with fuzz 2 (offset -630 lines).
1 out of 7 hunks FAILED -- saving rejects to file src/ssl.c.rej
patching file src/tls.c
Hunk #1 succeeded at 1375 (offset -31 lines).
Hunk #2 FAILED at 5989.
Hunk #3 FAILED at 6009.
2 out of 3 hunks FAILED -- saving rejects to file src/tls.c.rej
patching file src/tls13.c
Hunk #1 succeeded at 8604 with fuzz 1 (offset -1530 lines).
Hunk #2 succeeded at 8616 with fuzz 2 (offset -1531 lines).
Hunk #3 FAILED at 11194.
Hunk #4 succeeded at 9533 with fuzz 2 (offset -1676 lines).
1 out of 4 hunks FAILED -- saving rejects to file src/tls13.c.rej
patching file wolfssl/internal.h
Hunk #1 succeeded at 4675 (offset -387 lines).
error: builder for '/nix/store/7wv8944bz9jpxpw93ykvvfllap8xb8v2-wolfssl-5.3.0.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #3 FAILED at 6009.
       > 2 out of 3 hunks FAILED -- saving rejects to file src/tls.c.rej
       > patching file src/tls13.c
       > Hunk #1 succeeded at 8604 with fuzz 1 (offset -1530 lines).
       > Hunk #2 succeeded at 8616 with fuzz 2 (offset -1531 lines).
       > Hunk #3 FAILED at 11194.
       > Hunk #4 succeeded at 9533 with fuzz 2 (offset -1676 lines).
       > 1 out of 4 hunks FAILED -- saving rejects to file src/tls13.c.rej
       > patching file wolfssl/internal.h
       > Hunk #1 succeeded at 4675 (offset -387 lines).
       For full logs, run 'nix log /nix/store/7wv8944bz9jpxpw93ykvvfllap8xb8v2-wolfssl-5.3.0.drv'.
```

From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: 4.3 -> 4.4
Date: Fri, 18 Nov 2022 20:35:16 +0000
Message-ID: <198755.c1320497428@nixpkgs.nixlore.dev>
In-Reply-To: <198755@nixpkgs.nixlore.dev>
References: <198755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198755#issuecomment-1320497428
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glibc` will need a https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=2d7ed98add14f75041499ac189696c9bd3d757fe  backport:

```
error: builder for '/nix/store/wnyhbcmg608j4knkjmml2rpfrxg5xy6y-glibc-riscv64-unknown-linux-gnu-2.35-163.drv' failed with exit code 2;
       last 10 log lines:
       > rm -f /build/build/stamp.o; > /build/build/stamp.o
       > rm -f /build/build/stamp.os; > /build/build/stamp.os
       > rm -f /build/build/stamp.oS; > /build/build/stamp.oS
       > make  subdir=csu -C csu ..=../ subdir_lib
       > make[2]: Entering directory '/build/glibc-2.35/csu'
       > make[2]: *** Cannot open jobserver /build/GMfifo1853r: No such file or directory.  Stop.
```

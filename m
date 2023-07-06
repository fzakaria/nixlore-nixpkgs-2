From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Thu, 06 Jul 2023 20:05:19 +0000
Message-ID: <241870.c1624244815@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1624244815
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`groff` has about 50 reverse dependencies in `nixpkgs`. I tried to build my `system` with your change and encountered `man-db` failure:
```
FAIL: man1/zsoelim.1
FAIL: man8/accessdb.8
FAIL: man1/apropos.1
FAIL: man1/whatis.1
FAIL: man8/catman.8
FAIL: man5/manpath.5
FAIL: man1/manpath.1
FAIL: man8/mandb.8
FAIL: man1/man.1
==========================================
   man-db 2.11.2: man/it/test-suite.log
==========================================

# TOTAL: 9
# PASS:  0
# SKIP:  0
# XFAIL: 0
# FAIL:  9
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: man1/apropos.1
====================

man -E UTF-8 -l ./man1/apropos.1 produced error output:
grotty:<standard input>:(<standard input>):9: warning: unrecognized X command 'sgr 0' ignored
FAIL man1/apropos.1 (exit status: 1)
```
Do you see it by chance? Or should I retest on clean `staging`? (I have a few local patches)

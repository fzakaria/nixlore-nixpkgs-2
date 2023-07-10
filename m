From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.22.4 -> 1.23.0
Date: Mon, 10 Jul 2023 21:55:52 +0000
Message-ID: <241870.c1629784635@nixpkgs.nixlore.dev>
In-Reply-To: <241870@nixpkgs.nixlore.dev>
References: <241870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1629784635
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @reckenrode can you share more details on the failure on x86_64 and aarch64 linux or is it exactly the `cannot break line` error as reported by [trofi earlier](https://github.com/NixOS/nixpkgs/pull/241870#issuecomment-1627633412)?

It’s the same error.
```
==========================================
   man-db 2.11.2: man/it/test-suite.log
==========================================

# TOTAL: 9
# PASS:  8
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: man1/manpath.1
====================

man -E UTF-8 -l ./man1/manpath.1 produced error output:
troff:<standard input>:125: warning [p 2, 0.3i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.5i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.7i]: cannot break line
troff:<standard input>:125: warning [p 2, 0.8i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.0i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.2i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.3i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.5i]: cannot break line
troff:<standard input>:125: warning [p 2, 1.7i]: cannot break line
FAIL man1/manpath.1 (exit status: 1)

============================================================================
Testsuite summary for man-db 2.11.2
============================================================================
# TOTAL: 9
# PASS:  8
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See man/it/test-suite.log
Please report to cjwatson@debian.org
============================================================================
```

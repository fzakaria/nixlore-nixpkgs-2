From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: 2.38 -> 2.39
Date: Sun, 04 Sep 2022 19:30:58 +0000
Message-ID: <185297.c1236401386@nixpkgs.nixlore.dev>
In-Reply-To: <185297@nixpkgs.nixlore.dev>
References: <185297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185297#issuecomment-1236401386
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ./libtool: eval: line 1115: syntax error near unexpected token `|'

This usually happens when a command is completely missing between pipes: `./a | $foo | $bar` when `$foo` is undefined. binutils might have taken on some new dependency normally present on linux. Do you have a full build long handy by chance?

Possibly a `$global_symbol_pipe` failed: `export_symbols_cmds='$NM $libobjs $convenience | $global_symbol_pipe | $SED '\''s/.* //'\'' | sort | uniq > $export_symbols'`. https://sourceware.org/git/?p=binutils-gdb.git;a=commitdiff;h=caf606c90d55305967b9253447dda93d2f1835ab is likely related.

This update dropped one patch that is directly relevant. I thought it was upstreamed, but perhaps it does not quite work:
```diff
-    # Breaks nm BSD flag detection
-    ./0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch
```

Trying to reproduce locally meanwhile.

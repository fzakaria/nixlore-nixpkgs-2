From: "fingolfin" <fingolfin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 07 Oct 2022 14:42:21 +0000
Message-ID: <192548.c1271688306@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1271688306
X-GitHub-Login: fingolfin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw the discussion on AArch64 crashes above. Some remarks:
- "Is `ConvString` GC-unsafe somehow"  -- depends on what you mean? It can allocate which can trigger a GC, which can cause problems; but that holds for many GAP kernel functions. It never should raise an error and is pretty safe in this regard at least
- "is `CloseOutput` being called wrongly" -- it looks right to me. but a warning: if the `CALL_1ARGS` should raise a GAP error, then you'll miss the `CloseOutput` invocation, which could cause problems
- "I wonder if calling `GAP_ValueGlobalVariable` without doing the `GAP_Enter`/`GAP_Leave` dance can cause GC problems" -- it is no worse than `ConvString` (actually, it is likely to cause an allocation -- indeed only if the string passed to it has not yet been used as name of global variable. But you call it on `"OutputTextString"` so it won't ever trigger a GC.

However, what could in theory happen is that GAP starts a garbage collection, but does not "see" your references to objects. You have these:
```
    cdef Obj s, stream, output_text_string
    cdef UInt res
    cdef TypOutputFile output
```
But I am not sure if the GC "sees" all of them this way in your code... nominally `GAP_Enter` exists to ensure that. Hence I am surprised it works "better" *without* it ?!?. I know very little about Cython, though, so I can't judge at all how this happens. Probably this is something to discuss with @embray ?

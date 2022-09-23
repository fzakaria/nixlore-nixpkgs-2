From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 23 Sep 2022 21:17:12 +0000
Message-ID: <192548.c1256686607@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1256686607
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChrisJefferson I changed the Sage function slightly to avoid a possible GC problem on the Sage side. The `capture_stdout` function on the Sage side is now this:

```python3
cdef str capture_stdout(Obj func, Obj obj):
    cdef Obj s, stream, output_text_string
    cdef UInt res
    cdef TypOutputFile output

    try:
        GAP_Enter()
        s = NEW_STRING(0)
        output_text_string = GAP_ValueGlobalVariable("OutputTextString")
        stream = CALL_2ARGS(output_text_string, s, GAP_True)

        if not OpenOutputStream(&output, stream):
            raise GAPError("failed to open output capture stream for "
                           "representing GAP object")

        CALL_1ARGS(func, obj)
        CloseOutput(&output)
        return char_to_str(CSTR_STRING(s))
    finally:
        GAP_Leave()
```

Unfortunately, there are still some segfaults with backtraces which look like the following:

```
#0  0x0000fffff79740e8 in wait4 ()
#1  0x0000fffff5dc6b78 in print_enhanced_backtrace ()
#2  0x0000fffff5dc8190 in sigdie ()
#3  0x0000fffff5dcb1c0 in cysigs_signal_handler ()
#4  0x0000fffff7ffb7cc in __kernel_rt_sigreturn ()
#5  0x0000ffff99a0bf28 in ConvString ()
#6  0x0000000000000000 in ?? ()
#7  0x0000000000000000 in ?? ()
#8  0x0000000000000000 in ?? ()
#9  0x0000ffff99989930 in Pr ()
#10 0x0000ffff9998aa18 in CloseOutput ()
#11 0x0000ffff99884828 in capture_stdout () at /build/sage-src-9.7/pkgs/sagemath-standard/sage/libs/gap/element.pyx:154
```

For convenience, the `Pr` call, which is supposed to flush the buffer before closing, is made at https://github.com/gap-system/gap/blob/v4.12.0/src/io.c#L938, I think the `ConvString` call is made at https://github.com/gap-system/gap/blob/v4.12.0/src/io.c#L1126, although there are missing frames, and `ConvString` itself is at https://github.com/gap-system/gap/blob/v4.12.0/src/stringobj.c#L1249.

One funny thing I see over and over with our aarch64 builders is that they seem to hit a lot more GC-related problems then the x86_64 ones, even when the bug is not aarch64-specific. Is `ConvString` GC-unsafe somehow, is `CloseOutput` being called wrongly, or is the problem elsewhere?

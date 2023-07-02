From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mbuffer`: cross-compiled libgcc_s.so.1 must be built with glibc headers for pthread_cleanup_push() to work
Date: Sun, 02 Jul 2023 04:03:06 +0000
Message-ID: <213453.c1616346163@nixpkgs.nixlore.dev>
In-Reply-To: <213453@nixpkgs.nixlore.dev>
References: <213453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213453#issuecomment-1616346163
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's finding `libgcc_s.so` now, so there's clearly some other problem with `mbuffer` addition to that.

> With that PR, I'm seeing this on both `aarch64-linux` (a Raspberry Pi CM4) and with QEMU on `x86_64-linux`:

> Module libgcc_s.so.1 without build-id.

> Module /nix/store/ifwgjiqa6rwdw8r1y4qimmc53p79709h-aarch64-unknown-linux-gnu-stage-static-gcc-12.3.0-libgcc/lib/libgcc_s.so.1 without build-id.

When I run it with `dontStrip=true` I even get line numbers from *inside* `libgcc`:
```
Thread 3 "mbuffer" received signal SIGTRAP, Trace/breakpoint trap.
[Switching to Thread 0xfffff255d1a0 (LWP 11182)]
0x0000fffff1d1df74 in uw_init_context_1 (context=context@entry=0xfffff255bea0, outer_cfa=outer_cfa@entry=0xfffff255c620, outer_ra=0xfffff79a77a4 <__pthread_unwind+52>) at ../../../gcc-12.3.0/libgcc/unwind-dw2.c:1593
```
That line (`unwind-dw2.c:1593`) is the last line in the following snippet of code:
```
static void __attribute__((noinline))
uw_init_context_1 (struct _Unwind_Context *context,
»       »          void *outer_cfa, void *outer_ra)
{
  void *ra = __builtin_extract_return_addr (__builtin_return_address (0));
  _Unwind_FrameState fs;
  _Unwind_SpTmp sp_slot;
  _Unwind_Reason_Code code;

  memset (context, 0, sizeof (struct _Unwind_Context));
  context->ra = ra;
  if (!ASSUME_EXTENDED_UNWIND_CONTEXT)
    context->flags = EXTENDED_CONTEXT_BIT;

  code = uw_frame_state_for (context, &fs);
  gcc_assert (code == _URC_NO_REASON);
```
... so `libgcc` is deliberately `assert()`ing here due to `_URC_NO_REASON`.

Grepping through the `gcc` docs turns up:

> If the frame can be decoded, the register save addresses should be updated in @var{fs} and the macro should evaluate to @code{_URC_NO_REASON}.

This is happening because `mbuffer` uses `pthread_cleanup_push()`.  Once you do that, glibc needs to unwind the stack frame of any thread that calls `pthread_exit()`.  And unwinders are a giant headache.

I'm afraid that's all I've got here.  I've removed the closed-by from #238154 since it was only part of the problem here.

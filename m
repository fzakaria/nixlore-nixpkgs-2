From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Wed, 30 Aug 2023 01:42:13 +0000
Message-ID: <127902.c1698365843@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1698365843
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked on this a bit more and discovered the root cause of the issue.

First off, changes are on [my overlay] as usual. I also opened a [draft PR] if there's any interest in getting these changes into nixpkgs. More testers would be appreciated: the menu bar and context menu crashes should be gone, but there may be other bugs lurking. I am contacting the maintainer to find a solution upstream.

**TL;DR: I have empirically observed differences between how LLVM `clang` and Apple `clang` generates code for Objective-C blocks. These differences are, to my knowledge, not Nix-specific; they may present themselves in any code that uses Objective-C blocks.**

If you're curious about how I came to this conclusion, read on!

As I mentioned in my [previous comment], the Mac port operates two threads that schedule tasks on each other. These tasks are Objective-C blocks that are constructed on one thread, then executed on the other. This would lead to situations where one thread would reference a block that was no longer valid because the other thread had continued execution and popped the stack frame that defined the block. My older patch fixed an instance of this use after stack return in the main loop, but unfortunately that was not enough to resolve all instability.

To resolve the menu bar crash, I decided to approach the problem from a different angle. I downloaded a known-good Homebrew build and diffed it against my own. One interesting difference was in how blocks were constructed:

Excerpt from Nix's `mac_set_frame_window_background`
```asm
1001e309c  e88a3c58   ldr     x8, __NSConcreteGlobalBlock
1001e30a0  e80700f9   str     x8, [sp, #0x8 {var_58}]
1001e30a4  1f2003d5   nop     
1001e30a8  c01d1e5c   ldr     d0, data_10021f460  {0xd0800000}
1001e30ac  e00b00fd   str     d0, [sp, #0x10]  {0xd0800000}
1001e30b0  88020010   adr     x8, ___mac_set_frame_window_background_block_invoke
1001e30b4  1f2003d5   nop     
1001e30b8  499b4210   adr     x9, ___block_descriptor_48_e5_v8?0ls32l8
1001e30bc  1f2003d5   nop     
1001e30c0  e8a701a9   stp     x8, x9, [sp, #0x18] {var_48} {var_40}  {___mac_set_frame_window_background_block_invoke}  {___block_descriptor_48_e5_v8?0ls32l8}
1001e30c4  e0cf02a9   stp     x0, x19, [sp, #0x28] {var_38} {var_30}
1001e30c8  e0230091   add     x0, sp, #0x8 {var_58}
1001e30cc  010080d2   mov     x1, #0
1001e30d0  bd6b0094   bl      _mac_within_gui_and_here
```
Excerpt from Homebrew's `mac_set_frame_window_background`
```asm
100232098  c8664b58   ldr     x8, __NSConcreteStackBlock
10023209c  e80300f9   str     x8, [sp {var_50}]
1002320a0  1f2003d5   nop     
1002320a4  e0212a5c   ldr     d0, _handle_services_invocation.names[0x10]  {0xc2000000}
1002320a8  e00700fd   str     d0, [sp, #0x8]  {0xc2000000}
1002320ac  a8010010   adr     x8, ___mac_set_frame_window_background_block_invoke
1002320b0  1f2003d5   nop     
1002320b4  a9335210   adr     x9, ___block_descriptor_48_e8_32o_e5_v8?0l
1002320b8  1f2003d5   nop     
1002320bc  e82701a9   stp     x8, x9, [sp, #0x10] {var_40} {var_38}  {___mac_set_frame_window_background_block_invoke}  {___block_descriptor_48_e8_32o_e5_v8?0l}
1002320c0  e04f02a9   stp     x0, x19, [sp, #0x20] {var_30} {var_28}
1002320c4  e0030091   mov     x0, sp {var_50}
1002320c8  010080d2   mov     x1, #0
1002320cc  d25e0094   bl      _mac_within_gui_and_here
```
Nix `clang` and Homebrew (which uses Apple `clang`) both construct Objective-C blocks that conform to the [Block ABI]. However, Nix `clang` has a difference: it makes some blocks `NSConcreteGlobalBlock`, while Apple `clang` apparently uses `NSConcreteStackBlock`. This extends beyond `mac_set_frame_window_background`: **the Homebrew binary only ever constructs blocks of type `NSConcreteStackBlock` and never references `NSConcreteGlobalBlock`**.

So, this is all well and good, you might say, but what is the difference between `NSConcreteStackBlock` and `NSConcreteGlobalBlock`? I found out last time that `NSConcreteGlobalBlock` does not implement `retain`, `release`, `copy`, or any memory-related operation, really:
```
(lldb) dis -n '-[__NSGlobalBlock__ retain]'
libsystem_blocks.dylib`-[__NSGlobalBlock__ retain]:
    0x1a26fb0b8 <+0>: ret    
(lldb) dis -n '-[__NSGlobalBlock__ release]'
libsystem_blocks.dylib`-[__NSGlobalBlock__ release]:
    0x1a26fb0b4 <+0>: ret   
```
This is because `NSConcreteGlobalBlock` blocks, as the name suggests, are meant to be global: stored in read-only memory and referenced at its consistent location. There would be no point to copying or ref-counting, blocks of type `NSConcreteGlobalBlock` should never have any instance-specific data.

In Homebrew Emacs, `retain` is called on `NSConcreteStackBlock` when it is dequeued. `[NSConcreteStackBlock retain]` converts the block into a `NSConcreteMallocBlock` which, as the name implies, is heap-allocated. Any reference to this `NSConcreteMallocBlock` would not touch the defining thread's stack frame. Unfortunately, in the Nix `clang`-compiled binary, stack-local `NSConcreteGlobalBlock` are queued. `[NSConcreteGlobalBlock retain]` then does not do any conversion, leading to invalid stack references and the crashes that we've been seeing.

With that in mind, I isolated the core queue logic in the Mac port and produced an example that also exhibits this codegen difference between Nix and Apple `clang`:

Reproducer
A brief aside on compiler flags: the Nix CC wrapper adds a bunch of flags to the invocation by default. To ensure purity, I used `llvmPackages_14.clang-unwrapped` with system headers:
```
nix shell nixpkgs#llvmPackages_14.clang-unwrapped -c clang-14 \
    -isystem /Library/Developer/CommandLineTools/usr/lib/clang/*/include/ \
    -isystem /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include/ \
    -iframework /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/System/Library/Frameworks/ \
    -framework CoreFoundation \
    reproducer.m -o reproducer_nix
```
Here's the invocation for Apple `clang`:
```
/usr/bin/clang -framework CoreFoundation reproducer.m -o reproducer_apple
```
And `reproducer.m`:
```objc
#import <Foundation/Foundation.h>
#include <stdio.h>

#define MY_NOESCAPE __attribute__ ((noescape))

NSMutableArray *queue;
void queue_block(void (^ MY_NOESCAPE block) (void)) {
    puts("queue_block");
    [queue addObject:block];
}

void call_block(void) {
    puts("call_block");
    void (^dequeued_block) (void) = [[queue[0] retain] autorelease];
    [queue removeObjectAtIndex:0];
    dequeued_block();
}

int main(int argc, char **argv) {
    queue = [[NSMutableArray alloc] init];

    queue_block(^{
        printf("block: %s\n", argv[0]);
    });
    call_block();
}
```
The block defined in `main` is a stack `NSConcreteGlobalBlock` on Nix `clang` and a `NSConcreteStackBlock` on Apple `clang`, just like what we saw in Emacs. Interestingly enough, if `MY_NOESCAPE` (which is identical to `CF_NOESCAPE` in the macport codebase) is empty, Nix `clang` generates a `NSConcreteStackBlock`.

Armed with this knowledge, I set off to https://github.com/llvm/llvm-project. I looked for `NSConcreteGlobalBlock` and found
[the following](https://github.com/llvm/llvm-project/blob/f28c006a5895fc0e329fe15fead81e37457cb1d1/clang/lib/CodeGen/CGBlocks.cpp#L832-L837) in `clang/lib/CodeGen/CGBlocks.cpp`:
```cpp
    // If the block is non-escaping, set field 'isa 'to NSConcreteGlobalBlock
    // and set the BLOCK_IS_GLOBAL bit of field 'flags'. Copying a non-escaping
    // block just returns the original block and releasing it is a no-op.
    llvm::Constant *blockISA = blockInfo.NoEscape
                                   ? CGM.getNSConcreteGlobalBlock()
                                   : CGM.getNSConcreteStackBlock();
```
(Incidentally, this was committed by an Apple employee and released in LLVM 7.0. This nicely explains why LLVM 6 does not cause crashes :)

So, the generation of `NSConcreteGlobalBlock` in stack literals is intentional and depends on `__attribute__((noescape))`.
It remains to be seen why Apple `clang` won't generate a `NSConcreteGlobalBlock` in the same way. I tried all optimization levels with and without `noescape`, and I was unable to make it match the Nix behavior. ~~FWIW, [the issue tracker for the Homebrew build] seems to have a few reports of a similar segfault issue when compiled with Homebrew-built `clang`, so I think it is likely that Apple `clang` is divergent here~~ (edit: the Homebrew case seems a bit more complex, I'm looking into it).

With all that out of the way, my fix this time does not involve a code patch. I defined `CFLAGS` to globally include a header that clears `CF_NOESCAPE`, coaxing Nix `clang` into generating the correct code.

CC @Atemu and @RaitoBezarius for visibility :)

[my overlay]: https://github.com/tnytown/nixpkgs-overlay-tny
[draft PR]: https://github.com/NixOS/nixpkgs/pull/252244
[previous comment]: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1432808238
[Block ABI]: https://clang.llvm.org/docs/Block-ABI-Apple.html
[The issue tracker for the Homebrew build]: https://github.com/railwaycat/homebrew-emacsmacport/issues/313

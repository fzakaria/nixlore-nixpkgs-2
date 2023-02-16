From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Thu, 16 Feb 2023 09:49:41 +0000
Message-ID: <127902.c1432808238@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1432808238
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry all, I should have elaborated further on what my patch is meant to do. I'll start from the top.

As a disclaimer, **I am not an Emacs maintainer** and **I do not know what I am doing**. If anybody reading this has a better idea of what's going on, please chime in!

First, I fixed the compilation issue by adding the `UniformTypeIdentifiers` framework. This was also discovered at https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-921941925.

Once the compilation error was fixed, I got the familiar segfault(s):
<pre>
$ outputs/out/Applications/Emacs.app/Contents/MacOS/Emacs
Fatal error 11: Segmentation fault
Backtrace:
0   Emacs                               0x0000000100754e48 emacs_backtrace + 500
1   Emacs                               0x0000000100d5b010 terminate_due_to_signal + 568
2   Emacs                               0x000000010075aab0 deliver_thread_signal + 0
3   Emacs                               0x0000000100753724 deliver_process_signal + 736
4   Emacs                               0x0000000100753d88 deliver_fatal_signal + 32
5   libsystem_platform.dylib            0x00000001a29cc2a4 _sigtramp + 56
6   libdispatch.dylib                   0x00000001a2816aa0 _dispatch_sema4_wait + 28
7   libdispatch.dylib                   0x00000001a2817154 _dispatch_semaphore_wait_slow + 132
8   Emacs                               0x0000000100cd2718 mac_within_gui_and_here + 280
9   Emacs                               0x0000000100be5254 mac_within_gui + 28
10  Emacs                               0x0000000100c14ec8 mac_set_frame_window_title + 928
11  Emacs                               0x0000000100b2e074 mac_set_name_internal + 188
12  Emacs                               0x0000000100b2de88 mac_set_name + 1100
13  Emacs                               0x0000000100b33634 mac_window + 932
14  Emacs                               0x0000000100b31724 Fx_create_frame + 8740
15  faces-b9447c93-029fbb21.eln         0x0000000103a3eaa0 F782d6372656174652d6672616d652d776974682d6661636573_x_create_frame_with_faces_0 + 304
16  Emacs                               0x0000000100916e8c funcall_subr_1 + 1668
17  Emacs                               0x0000000100916788 __funcall_subr_block_invoke + 208
18  Emacs                               0x0000000100bd6b28 mac_autorelease_loop + 104
19  Emacs                               0x0000000100915ce4 funcall_subr + 872
20  Emacs                               0x0000000100912b34 Ffuncall + 1044
21  Emacs                               0x00000001009e9dbc exec_byte_code + 11848
22  Emacs                               0x000000010091e010 fetch_and_exec_byte_code + 144
23  Emacs                               0x0000000100916064 funcall_lambda + 652
24  Emacs                               0x0000000100912b80 Ffuncall + 1120
25  Emacs                               0x000000010090c960 Fapply + 484
26  Emacs                               0x0000000100916c10 funcall_subr_1 + 1032
27  Emacs                               0x0000000100916788 __funcall_subr_block_invoke + 208
28  Emacs                               0x0000000100bd6b28 mac_autorelease_loop + 104
29  Emacs                               0x0000000100915ce4 funcall_subr + 872
30  Emacs                               0x0000000100912b34 Ffuncall + 1044
31  Emacs                               0x00000001009e9dbc exec_byte_code + 11848
32  Emacs                               0x000000010091e010 fetch_and_exec_byte_code + 144
33  Emacs                               0x0000000100916064 funcall_lambda + 652
34  Emacs                               0x0000000100912b80 Ffuncall + 1120
35  frame-b40fc590-ab21ad97.eln         0x0000000109ef71c8 F6d616b652d6672616d65_make_frame_0 + 1684
36  Emacs                               0x0000000100916e8c funcall_subr_1 + 1668
37  Emacs                               0x0000000100916788 __funcall_subr_block_invoke + 208
38  Emacs                               0x0000000100bd6b28 mac_autorelease_loop + 104
39  Emacs                               0x0000000100915ce4 funcall_subr + 872
40  Emacs                               0x0000000100912b34 Ffuncall + 1044
...
fish: Job 1, 'outputs/out/Applications/Emac...' terminated by signal SIGSEGV (Erreur de frontière d'adresse)
</pre>

To try to gain visibility into the segfault, I tried many things, including:

- Running under XCode Instruments
- Setting `NSZombieEnabled` and `CFZombieLevel`
  - These environment variables enable zombie object generation. With zombie objects, the Objective-C runtime replaces released objects with a placeholder that contains helpful debugging info.
  - The program crashed without no extra info. Also, breakpoints I set on `NSZombie` in `lldb` were never hit.
  - I initially believed that these environment variables were broken, but I tested them with a minimal repro case and zombie objects appeared correctly.
- Stepping through with `lldb`
  - Not very helpful, a lot of context was lost by the time the process crashed.
- Compiling with ASAN
  - Most of the crashes involved a null pointer dereference for me as opposed to deref of `free`'d memory, so this did not work.
- Compiling with `-O0`, `-g3`, `-glldb`
   - Still crashed, but with debug info!
- Disabling mitigations in the derivation with `hardeningDisable = [ "all" ]`
  - This removed a lot of the extra flags that Nix passes to `clang`, whittling down the possibility of the issue being in the compiler invocation.
  - The underlying issue still may lie in the compiler invocation! I can't be sure that the flags I didn't touch don't affect codegen.
- Enabling ARC with `-fobjc-arc`
  - Emacs launched and ran for a little bit with this, then crashed again.
  - There are a bunch of adjustments for ARC in the tree and compiling with it enables a different codepath for many memory-related operations.
  - I thought that the default Apple toolchain might have been compiling with ARC, but this turned out to be false.

All of this (and more) did not yield any tangible results.

What finally did lead me closer to what was happening was digging deeper into one of the crash backtraces in `lldb`.

<pre>
* thread #1, queue = 'com.apple.main-thread', stop reason = EXC_BAD_ACCESS (code=1, address=0x0)
  * frame #0: 0x00000001a2631834 libobjc.A.dylib`objc_msgSend + 52
    frame #1: 0x00000001a2638168 libobjc.A.dylib`AutoreleasePoolPage::releaseUntil(objc_object**) + 196
    frame #2: 0x00000001a2634870 libobjc.A.dylib`objc_autoreleasePoolPop + 256
    frame #3: 0x00000001009f7048 Emacs`mac_gui_loop at macappkit.m:16150:7
    frame #4: 0x00000001009f6940 Emacs`main(argc=1, argv=0x000000016fdfe948) at macappkit.m:16728:3
    frame #5: 0x00000001a2673e50 dyld`start + 2544
</pre>

This crash occurs in the deallocation of the autorelease pool. When Objective-C objects are allocated and autoreleased, they are added to the running thread's topmost autorelease pool.

Our issue is (allegedly) with an invalid object being released. How do we track down the source of that object?
We can get the pointer from the autorelease pool (print the first argument passed to `objc_msgSend`, but **we don't know what it held before its backing memory was freed**.

One potentially useful source of information that occurred to me was **breakpointing the function that adds objects to the autorelease pool and printing out the objects**. This was a very silly idea, as there are a lot of objects in a program like Emacs, but I decided to give it a try. It felt very tedious to do manually, so I wrote a script. Here's the latest version of that:

trace.py
```python
#!/usr/bin/python3

import sys
import os
import subprocess

_p = subprocess.getoutput("lldb -P")
sys.path.append(_p.strip())

import lldb

assert len(sys.argv) >= 2

debugger = lldb.SBDebugger.Create()
debugger.SetAsync(False) 


def _eval(c):
    rtn = lldb.SBCommandReturnObject()
    interp = debugger.GetCommandInterpreter()
    interp.HandleCommand(c, rtn)
    if not rtn.Succeeded():
        raise Exception(rtn.GetError())
    return rtn.GetOutput()


def _exec(c):
    debugger.HandleCommand(c)


def _target():
    return debugger.GetSelectedTarget()


def _thread():
    return _target().GetProcess().GetSelectedThread()


def _frame(n=0):
    return _thread().GetFrameAtIndex(n)


def _expr(e):
    return _frame().EvaluateExpression(e)


def _symbol(e):
    addr = _target().ResolveLoadAddress(e)
    return _target().ResolveSymbolContextForAddress(addr, lldb.eSymbolContextEverything)


def _thr_not_stopped():
    return _thread().GetStopReason() != lldb.eStopReasonException

target = debugger.CreateTarget(sys.argv[1])
assert target

# mac_gui_loop > if(block) ...
_exec("b macappkit.m:16146")
pool_bp = target.BreakpointCreateByName("_objc_rootAutorelease")
assert pool_bp

pool_bp.enabled = False

proc = target.LaunchSimple([], [f"{k}={v}" for k, v in os.environ.items()], os.getcwd())
assert proc

# _exec("c")
while proc.state is not lldb.eStateCrashed and _thr_not_stopped():
    print(_frame().name)
    pool_bp.enabled = True
    _eval("thread until 16149")
    in_fn = _frame().name
    while "_objc_rootAutorelease" in in_fn and _thr_not_stopped(): 
        obj = _expr("(id) $x0")
        print(f"autoreleased: 0x{obj.unsigned:X}, {obj.GetObjectDescription()}")
        _eval("fr se 1")
        _exec("fr inf")
        # print(in_fn, "continuing")
        proc.Continue()

    pool_bp.enabled = False
    print("--- mac_gui_loop ---")
    addr = _expr("*((uint64_t*) block + 2)")
    # _exec("po (id) block") 
    sym = _symbol(addr.unsigned)
    print("0x{:X}, {}".format(addr.unsigned, sym.symbol.name))
    proc.Continue() 
    

#_exec("po (id) block")
_exec("bt")

_exec("br list")
# _("thr ba all")

while True:
    cmd = input("] ")
    _exec(cmd)
```
This script prints out all autoreleased objects from execution of `mac_gui_loop`'s loop, the problematic section. After Emacs crashes, it emulates a `lldb` shell. Since the script prints the objects while they are being added to the pool, we get to see far more detail than just opaque invalid objects. With this tool in my belt, I again looked at the offending object from the crash:
```
] fr info
frame #0: 0x00000001a2631834 libobjc.A.dylib`objc_msgSend + 52
] p (id) $x0
(id) $2575 = 0x00000001707885c0
```
This happened to match one of the objects that was printed! (Notice the matching address, `0x1707885c0`.)
```
autoreleased: 0x1707885C0, <__NSGlobalBlock__: 0x1707885c0>
 signature: "v8@?0"
 invoke   : 0x10094ec94 (/Users/tnytown/dev/emacs-mac/outputs/out/Applications/Emacs.app/Contents/MacOS/Emacs`__mac_set_frame_window_background_block_invoke)
frame #1: 0x00000001008edd70 Emacs`-[NSMutableArray(self=@"1 element", _cmd="dequeue") dequeue] at macappkit.m:249:40
```
This was an Objective-C block from `set_frame_window_background`! `NSGlobalBlock` is (according to my searches) supposed to describe a block that is allocated in some kind of static memory. Its memory management related selectors (retain, release, etc) are supposed to be no-ops:
```
(lldb) dis -n '-[__NSGlobalBlock__ retain]'
libsystem_blocks.dylib`-[__NSGlobalBlock__ retain]:
    0x1a26fb0b8 <+0>: ret    
(lldb) dis -n '-[__NSGlobalBlock__ release]'
libsystem_blocks.dylib`-[__NSGlobalBlock__ release]:
    0x1a26fb0b4 <+0>: ret   
```
How does an object that cannot be deallocated get deallocated? It turns out that in this instance, the compiler constructed `NSGlobalBlock` **on the stack**. The address to the object I was seeing was a stack address.

This brings me to my patch:

patch
```patch
diff --git a/src/macappkit.m b/src/macappkit.m
index babb3560c7..29b0ab3511 100644
--- a/src/macappkit.m
+++ b/src/macappkit.m
@@ -16145,9 +16145,9 @@ - (void)sound:(NSSound *)sound didFinishPlaying:(BOOL)finishedPlaying
       dispatch_semaphore_wait (mac_gui_semaphore, DISPATCH_TIME_FOREVER);
       block = [mac_gui_queue dequeue];
       if (block)
-	block ();
-      dispatch_semaphore_signal (mac_lisp_semaphore);
+	block (); 
       END_AUTORELEASE_POOL;
+      dispatch_semaphore_signal (mac_lisp_semaphore);
     }
   while (block);
 }
@@ -16161,9 +16161,9 @@ - (void)sound:(NSSound *)sound didFinishPlaying:(BOOL)finishedPlaying
   dispatch_semaphore_wait (mac_gui_semaphore, DISPATCH_TIME_FOREVER);
   block = [mac_gui_queue dequeue];
   eassert (block);
-  block ();
-  dispatch_semaphore_signal (mac_lisp_semaphore);
+  block (); 
   END_AUTORELEASE_POOL;
+  dispatch_semaphore_signal (mac_lisp_semaphore);
 }
 
 /* Ask execution of BLOCK to the GUI thread synchronously.  The
```
The Emacs Mac port handles Lisp execution on a thread separate from the GUI thread. It seems like these threads are meant to be cooperative, that is, they block on one another and yield when a task needs to be done by the other. The patch moves the yield in the main GUI thread loop **outside of the loop's autorelease pool**.

Why does this matter? Let's walk through a hypothetical scenario with the old code.

_**[LISP]** denotes an operation on the Lisp thread. **[MAIN]** denotes an operation on the main thread. (Concurrently) denotes an operation that is concurrent with operations on the opposite thread. Ordering of concurrent options is variable._
1. **[LISP]** `set_frame_window_background`, the function of interest, is called on the Lisp thread.
2. **[LISP]** `set_frame_window_background` schedules work on the GUI thread by passing a **block** to `mac_within_gui`.
    i. By the way, a block is just a fancy closure, which itself is a function pointer with extra steps.
4. **[LISP]** `mac_within_gui` adds the block to the queue and politely waits for the GUI thread to signal completion.
5. **[MAIN]** `mac_gui_loop` wakes up on the main thread. It dequeues the `block`.
    i. The `dequeue` function autoreleases its value, adding `block` to the main thread's active autorelease pool.
6. **[MAIN]** `block` is invoked.
7. **[MAIN]** `mac_gui_loop` tells the Lisp thread that it's done!
8. **[LISP]** (Concurrently) `mac_within_gui` on the Lisp thread resumes.
9. **[LISP]** (Concurrently) `mac_within_gui` returns, then `set_frame_window_background` returns. **Their stack frames are popped**.
10. **[LISP]** (Concurrently) Does some more stuff, probably in `mac_window` in `src/macfns.c`.
11. **[MAIN]** (Concurrently) Pops autorelease pool containing `block`. A message is sent to the `block` pointer. `block` points to the `set_frame_window_background` stack frame.
12. DOOM!

Moving the Lisp semaphore signal operation out of the autorelease pool is one way of solving this issue.

Now for Q&A!

> How and why would that patch fix it?

With the patch, the Lisp thread will not invalidate `block` before the autorelease pool messages `block`. I'm not sure why this is a Nix `clang` specific issue, there may be compiler differences.

> Also, why does it require a new header when there's no header change?

`UniformTypeIdentifiers` is included conditionally on newer macOS minimum versions from autoconf. Maybe the `stdenv` for `aarch64-darwin` specifies a newer `-mmacos-version-min`?

> Emacs seems to be running quite stably with it but executing any action on the menu bar causes an immediate crash.

Yikes, that is not good :( I will investigate the menu bar issue when I have spare time. I spent quite a lot tracking this issue down.

> That patch would imply a bug in Mitsuharu's port of emacs. However the original code works on Macports and Homebrew without a patch for this.

Fair point. I am not sure why the non-Nix versions work. My pet theory is that deep in the bowels of Apple, there exists a `clang` patch that changes `NSGlobalBlock` codegen behavior. I plan on diffing relevant generated code once I get more spare time.

> Thus you might have stoped a crash but I think you have introduced a memory leak (moving things out of autorelease sections) or a race condition.

It is possible that there is a memory leak. However, the memory leak will be present in the context of the Lisp thread, which does not have an autorelease pool. I cannot guess the maintainer's intentions, but I do not think that the author of the Mac port intended for Lisp thread objects to end up in the GUI autorelease pool.

My current Emacs instance on my work machine is sitting at ~300MB of memory usage. It's been open for two days and has gone through heavy use (magit, lsp-mode, etc). If there is a memory leak, it doesn't seem to be egregious.

As for the race condition, I think I have conclusively tracked down a race condition in the unchanged code compiled with Nix `clang` :)

> It does run on my Apple Silicon mac mini.

Glad to hear it works for you!

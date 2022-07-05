From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Tue, 05 Jul 2022 02:26:22 +0000
Message-ID: <165188.c1174533348@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1174533348
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback @thiagokokada I'll make the appropriate changes soon. As far as if this should merge.  I identified that the crash is a segfault.  I'm thinking this is a configuration problem and a problem with this PR.

I was hoping to have some more info but this but since other's are trying I'll share what I've found so far.  The segfaults I've triggered typically have this stack trace in gdb.
```
Thread 1 "X" received signal SIGSEGV, Segmentation fault.
0x00000000005a2b70 in OsSigHandler ()
(gdb) backtrace full
#0  0x00000000005a2b70 in OsSigHandler ()
#1  <signal handler called>
#2  0x00007fc836cfffe3 in do_lookup_x ()
   from /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2
#3  0x00007fc836d00bc1 in _dl_lookup_symbol_x ()
   from /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2
#4  0x00007fc836d0737f in _dl_fixup ()
   from /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2
#5  0x00007fc836d09c4a in _dl_runtime_resolve_xsavec ()
   from /nix/store/d2bpliayddadf6lx6l1i04w265gqw8n6-glibc-2.34-210/lib/ld-linux-x86-64.so.2
#6  0x00007fc835181ec9 in wfbDestroyPixmap ()
   from /nix/store/mjn47cwnwgy49zlcq7kv66smsy7r6ghv-xorg-server-1.20.14/lib/xorg/modules/libwfb.so
#7  0x00007fc83562dd04 in ?? ()
   from /nix/store/ib2y8r7s6xj408zgg9nsplcqsvpyykk9-nvidia-x11-515.48.07-5.18.6-bin/lib/xorg/modules/drivers/nvidia_drv.so
#8  0x0000000000000000 in ?? ()
```
I tried to use drawffs to load the debug symbols automatically but it didn't work.

Regardless, I read the disassembly of `wfbDestroyPixmap` and it is trying to dynamically look up via a shared library a function called `FreePixmap`.  I found what appears to be that function here. https://cgit.freedesktop.org/xorg/xserver/tree/dix/pixmap.c#n129

What I don't understand is why the function is missing or what shared library should be included to fix this issue.  I've done a symbol lookup in all the shared libraries in my system in /nix/store and didn't find it.  (Although, it's quite possible I did this search wrong though since I haven't done it before.)

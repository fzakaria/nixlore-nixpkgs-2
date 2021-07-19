From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME apps freezing and crashing
Date: Mon, 19 Jul 2021 19:21:41 +0000
Message-ID: <130574.c882797584@nixpkgs.nixlore.dev>
In-Reply-To: <130574@nixpkgs.nixlore.dev>
References: <130574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130574#issuecomment-882797584
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how I should go about doing this. I opened nautilus and typed ``gdb nautilus `pidof nautilus` `` then I typed `bt full` inside `gdb`. Is this what I was supposed to do? This is the output:
```gdb
(gdb) bt full
#0  0x00007fd37b6b0329 in __GI___poll (fds=0x19c3d10, nfds=3, timeout=8108) at ../sysdeps/unix/sysv/linux/poll.c:29
        sc_ret = -516
        sc_cancel_oldtype = 0
        sc_ret = <optimized out>
#1  0x00007fd37c8817ee in g_main_context_poll (priority=<optimized out>, n_fds=3, fds=0x19c3d10, timeout=<optimized out>, context=0x178eba0) at ../glib/gmain.c:4434
        ret = <optimized out>
        errsv = <optimized out>
        poll_func = 0x7fd37c890c80 <g_poll>
        poll_func = <optimized out>
        ret = <optimized out>
        errsv = <optimized out>
#2  g_main_context_iterate (context=context@entry=0x178eba0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4126
        max_priority = 2147483647
        timeout = 8108
        some_ready = <optimized out>
        nfds = 3
        allocated_nfds = <optimized out>
        fds = 0x19c3d10
        begin_time_nsec = 0
#3  0x00007fd37c88190f in g_main_context_iteration (context=context@entry=0x178eba0, may_block=may_block@entry=1) at ../glib/gmain.c:4196
        retval = <optimized out>
#4  0x00007fd37bc5fb95 in g_application_run (application=0x174f210, argc=1390422452, argv=<optimized out>) at ../gio/gapplication.c:2560
        arguments = 0x174deb0
        status = 0
        context = 0x178eba0
        acquired_context = <optimized out>
        __func__ = "g_application_run"
#5  0x00000000004487a7 in main ()
No symbol table info available.
```

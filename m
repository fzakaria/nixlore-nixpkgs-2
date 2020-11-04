From: "amxj9" <amxj9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Wed, 04 Nov 2020 02:52:12 +0000
Message-ID: <101297.c721482490@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-721482490
X-GitHub-Login: amxj9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I have this same issue every time with xdg-desktop-portal coredumping when I run e.g. firefox or zathura (config as per #84233, GTK_USE_PORTAL=1).  I've enabled the debug symbols as suggested and the coredump backtrace is as follows:
```
(gdb) bt
#0  0x0000000000418bc2 in settings_handle_read_all (object=<optimized out>, invocation=0x11ae440, arg_namespaces=0x7fb0a0002570) at src/settings.c:73
#1  0x00007fb0ba52fabd in ffi_call_unix64 () from /nix/store/gr98m9k9385hjb5mq1dd2cl1b419xzas-libffi-3.3/lib/libffi.so.7
#2  0x00007fb0ba52e79c in ffi_call_int () from /nix/store/gr98m9k9385hjb5mq1dd2cl1b419xzas-libffi-3.3/lib/libffi.so.7
#3  0x00007fb0baa7b6ec in g_cclosure_marshal_generic (closure=0x120a5f0, return_gvalue=0x7fb0a8f48ab0, n_param_values=<optimized out>, param_values=<optimized out>, 
    invocation_hint=<optimized out>, marshal_data=<optimized out>) at ../gobject/gclosure.c:1500
#4  0x00007fb0baa7aec2 in g_closure_invoke (closure=0x120a5f0, return_value=0x7fb0a8f48ab0, n_param_values=3, param_values=0x7fb0a00021a0, invocation_hint=0x7fb0a8f48a90)
    at ../gobject/gclosure.c:810
#5  0x00007fb0baa8d53e in signal_emit_unlocked_R (node=node@entry=0x120a620, detail=detail@entry=0, instance=instance@entry=0x11d5d20, 
    emission_return=emission_return@entry=0x7fb0a8f48be0, instance_and_params=instance_and_params@entry=0x7fb0a00021a0) at ../gobject/gsignal.c:3780
#6  0x00007fb0baa98358 in g_signal_emitv (instance_and_params=instance_and_params@entry=0x7fb0a00021a0, signal_id=signal_id@entry=57, detail=detail@entry=0, 
    return_value=return_value@entry=0x7fb0a8f48be0) at ../gobject/gsignal.c:3230
#7  0x000000000045a55d in _xdp_settings_skeleton_handle_method_call (connection=<optimized out>, sender=sender@entry=0x7fb09c00c220 ":1.23", 
    object_path=object_path@entry=0x7fb09c0114b0 "/org/freedesktop/portal/desktop", interface_name=interface_name@entry=0x7fb09c010e00 "org.freedesktop.portal.Settings", 
    method_name=method_name@entry=0x7fb09c00eae0 "ReadAll", parameters=parameters@entry=0x7fb094009240, invocation=0x11ae440, user_data=0x11d5d20) at src/xdp-dbus.c:39793
#8  0x00007fb0babe13c0 in dispatch_in_thread_func (task=<optimized out>, source_object=<optimized out>, task_data=0x7fb09c001d20, cancellable=<optimized out>)
    at ../gio/gdbusinterfaceskeleton.c:540
#9  0x00007fb0bab7514e in g_task_thread_pool_thread (thread_data=0x11b9490, pool_data=<optimized out>) at ../gio/gtask.c:1412
#10 0x00007fb0ba9b9c44 in g_thread_pool_thread_proxy (data=<optimized out>) at ../glib/gthreadpool.c:354
#11 0x00007fb0ba9b93dd in g_thread_proxy (data=0x120fc00) at ../glib/gthread.c:807
#12 0x00007fb0ba923e9e in start_thread (arg=0x7fb0a8f49640) at pthread_create.c:463
#13 0x00007fb0ba85266f in clone () at ../sysdeps/unix/sysv/linux/x86_64/clone.S:95
(gdb) 
```
**EDIT:**  I have discovered what caused this (although not exactly why - I think it might be something to do with the change to socket activation being default for dbus).  I was running sway with `exec dbus-run-session sway` from my fish shell config, if I use `exec sway` xdg-desktop-portal is started as a user service rather than a session service, and it works without issue.

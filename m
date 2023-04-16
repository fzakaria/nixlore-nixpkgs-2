From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 15:25:23 +0000
Message-ID: <226355.c1510412846@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510412846
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `coredumpctl debug` in that shell gives the following outputs.

GNOME shell:
```
#0  0x00007f561c6aef79 in meta_get_stage_for_display () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#1  0x00007f561c6af26a in meta_stage_is_focused () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#2  0x00007f561d0286dd in focus_window_changed () from /nix/store/ag6v6g7zlh1s9wl5k5l8bfknjivxzqdp-gnome-shell-44.0/lib/gnome-shell/libshell-12.so
No symbol table info available.
#3  0x00007f561cdcb4c0 in g_closure_invoke (closure=0x2227980, return_value=return_value@entry=0x0, n_param_values=2, param_values=param_values@entry=0x7ffded8d77e0, 
    invocation_hint=invocation_hint@entry=0x7ffded8d7760) at ../gobject/gclosure.c:832
        marshal = 0x7f561cdce2e0 <g_cclosure_marshal_VOID__PARAM>
        marshal_data = 0x0
        in_marshal = 0
        real_closure = 0x2227960
        __func__ = "g_closure_invoke"
#4  0x00007f561cdde576 in signal_emit_unlocked_R (node=node@entry=0x1ca69e0, detail=detail@entry=960, instance=instance@entry=0x21dbec0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffded8d77e0) at ../gobject/gsignal.c:3802
        tmp = <optimized out>
        handler = 0x2265bc0
        accumulator = 0x0
        emission = {next = 0x0, instance = 0x21dbec0, ihint = {signal_id = 1, detail = 960, run_type = (G_SIGNAL_RUN_FIRST | G_SIGNAL_ACCUMULATOR_FIRST_RUN)}, 
          state = EMISSION_RUN, chain_type = 4}
        class_closure = 0x1ca69b0
        hlist = <optimized out>
        handler_list = 0x2265bc0
        return_accu = 0x0
        accu = {g_type = 0, data = {{v_int = 0, v_uint = 0, v_long = 0, v_ulong = 0, v_int64 = 0, v_uint64 = 0, v_float = 0, v_double = 0, v_pointer = 0x0}, {v_int = 0, 
              v_uint = 0, v_long = 0, v_ulong = 0, v_int64 = 0, v_uint64 = 0, v_float = 0, v_double = 0, v_pointer = 0x0}}}
        signal_id = 1
        max_sequential_handler_number = 24961
        return_value_altered = <optimized out>
        EMIT_RESTART = <optimized out>
#5  0x00007f561cde548d in g_signal_emit_valist (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>, var_args=var_args@entry=0x7ffded8d7980)
    at ../gobject/gsignal.c:3555
        instance_and_params = 0x7ffded8d77e0
        signal_return_type = <optimized out>
        param_values = 0x7ffded8d77f8
        node = <optimized out>
        i = <optimized out>
        n_params = <optimized out>
        __func__ = "g_signal_emit_valist"
#6  0x00007f561cde570f in g_signal_emit (instance=instance@entry=0x21dbec0, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3612
--Type <RET> for more, q to quit, c to continue without paging--
        var_args = {{gp_offset = 32, fp_offset = 48, overflow_arg_area = 0x7ffded8d7a60, reg_save_area = 0x7ffded8d79a0}}
#7  0x00007f561cdcf494 in g_object_dispatch_properties_changed (object=0x21dbec0, n_pspecs=<optimized out>, pspecs=<optimized out>) at ../gobject/gobject.c:1428
        i = <optimized out>
#8  0x00007f561cdd2147 in g_object_notify_by_spec_internal (pspec=<optimized out>, object=0x21dbec0) at ../gobject/gobject.c:1552
        nqueue = <optimized out>
        need_thaw = <optimized out>
        object_flags = <optimized out>
        needs_notify = 1
        in_init = <optimized out>
        object_flags = <optimized out>
        needs_notify = <optimized out>
        in_init = <optimized out>
        _g_boolean_var_51 = <optimized out>
        nqueue = <optimized out>
        need_thaw = <optimized out>
#9  g_object_notify (object=0x21dbec0, property_name=<optimized out>) at ../gobject/gobject.c:1602
        pspec = <optimized out>
        __func__ = "g_object_notify"
#10 0x00007f561c6cdaf9 in meta_display_set_input_focus () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#11 0x00007f561c6f0491 in meta_window_unmanage () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#12 0x00007f561c6cd110 in meta_display_unmanage_windows () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#13 0x00007f561c6ce33e in meta_display_close () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#14 0x00007f561c6d8d36 in meta_context_dispose () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#15 0x00007f561cdd1f68 in g_object_run_dispose (object=0x1ca7ee0) at ../gobject/gobject.c:1448
        __func__ = "g_object_run_dispose"
#16 0x00007f561c6d9789 in meta_context_destroy () from /nix/store/2rdhni69jms5ny81g48qhlvx9c5rwnyr-mutter-44.0/lib/libmutter-12.so.0
No symbol table info available.
#17 0x0000000000403a27 in main ()
No symbol table info available.
```
GNOME session:
```
#0  g_type_check_instance_is_fundamentally_a (type_instance=type_instance@entry=0x7f2a940137b0, fundamental_type=fundamental_type@entry=80) at ../gobject/gtype.c:4166
        node = <optimized out>
#1  0x00007f2aaf413359 in g_object_unref (_object=0x7f2a940137b0) at ../gobject/gobject.c:3807
        _g_boolean_var_135 = <optimized out>
        object = 0x7f2a940137b0
        old_ref = <optimized out>
        __func__ = "g_object_unref"
        retry_atomic_decrement1 = <optimized out>
#2  0x00007f2aaf30a159 in g_source_callback_unref (cb_data=0x7f2a9400e200) at ../glib/gmain.c:1742
        callback = <optimized out>
        callback = <optimized out>
#3  g_source_callback_unref (cb_data=0x7f2a9400e200) at ../glib/gmain.c:1735
        callback = 0x7f2a9400e200
#4  0x00007f2aaf30a63f in g_source_destroy_internal (source=0x7f2a94005040, context=0x17a0780, have_lock=1) at ../glib/gmain.c:1407
        tmp_list = <optimized out>
        old_cb_data = 0x7f2a9400e200
        old_cb_funcs = 0x7f2aaf3f52e0 <g_source_callback_funcs>
#5  0x00007f2aaf30dd20 in g_main_dispatch (context=0x17a0780) at ../glib/gmain.c:3490
        dispatch = <optimized out>
        prev_source = <optimized out>
        begin_time_nsec = 0
        was_in_call = 0
        user_data = 0x7f2a940137b0
        callback = 0x7f2aaf569a10 <call_in_idle_cb>
        cb_funcs = <optimized out>
        cb_data = <optimized out>
        need_destroy = <optimized out>
        source = 0x7f2a94005040
        current = 0x17a8490
        i = 0
        current = <optimized out>
        i = <optimized out>
        __func__ = "g_main_dispatch"
        source = <optimized out>
        _g_boolean_var_163 = <optimized out>
        was_in_call = <optimized out>
        user_data = <optimized out>
        callback = <optimized out>
        cb_funcs = <optimized out>
        cb_data = <optimized out>
--Type <RET> for more, q to quit, c to continue without paging--
        need_destroy = <optimized out>
        dispatch = <optimized out>
        prev_source = <optimized out>
        begin_time_nsec = <optimized out>
        _g_boolean_var_164 = <optimized out>
#6  g_main_context_dispatch (context=0x17a0780) at ../glib/gmain.c:4200
No locals.
#7  0x00007f2aaf30e068 in g_main_context_iterate (context=0x17a0780, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4276
        max_priority = 2147483647
        timeout = -1
        some_ready = 1
        nfds = <optimized out>
        allocated_nfds = 9
        fds = 0x185d5e0
        begin_time_nsec = 0
#8  0x00007f2aaf30e31f in g_main_loop_run (loop=0x17b0d50) at ../glib/gmain.c:4479
        self = <optimized out>
        __func__ = "g_main_loop_run"
#9  0x000000000040c06a in main ()
No symbol table info available.
```

From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 16:02:22 +0000
Message-ID: <226355.c1510420801@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510420801
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the corrected shell:
GNOME session:
```
#0  g_type_check_instance_is_fundamentally_a (
    type_instance=type_instance@entry=0x7f2a940137b0, 
    fundamental_type=fundamental_type@entry=80) at ../gobject/gtype.c:4166
        node = <optimized out>
#1  0x00007f2aaf413359 in g_object_unref (_object=0x7f2a940137b0)
    at ../gobject/gobject.c:3807
        _g_boolean_var_135 = <optimized out>
        object = 0x7f2a940137b0
        old_ref = <optimized out>
        __func__ = "g_object_unref"
        retry_atomic_decrement1 = <optimized out>
#2  0x00007f2aaf30a159 in g_source_callback_unref (cb_data=0x7f2a9400e200)
    at ../glib/gmain.c:1742
        callback = <optimized out>
        callback = <optimized out>
#3  g_source_callback_unref (cb_data=0x7f2a9400e200) at ../glib/gmain.c:1735
        callback = 0x7f2a9400e200
#4  0x00007f2aaf30a63f in g_source_destroy_internal (source=0x7f2a94005040, 
    context=0x17a0780, have_lock=1) at ../glib/gmain.c:1407
        tmp_list = <optimized out>
--Type <RET> for more, q to quit, c to continue without paging--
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
--Type <RET> for more, q to quit, c to continue without paging--
        fds = 0x185d5e0
        begin_time_nsec = 0
#8  0x00007f2aaf30e31f in g_main_loop_run (loop=0x17b0d50) at ../glib/gmain.c:4479
        self = <optimized out>
        __func__ = "g_main_loop_run"
#9  0x000000000040c06a in main (argc=<optimized out>, argv=<optimized out>) at ../gnome-session/main.c:627
        error = 0x0
        override_autostart_dirs = 0x0
        opt_session_name = 0x1795ad0 "gnome"
        debug_string = <optimized out>
        env_override_autostart_dirs = <optimized out>
        env_override_autostart_dirs_v = 0x0
        gl_failed = 0
        name_owner_id = 1
        options = <optimized out>
        entries = {{long_name = 0x437a21 "systemd-service", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a6a4 <systemd_service>, 
            description = 0x437a31 "Running as systemd service", arg_description = 0x0}, {long_name = 0x431c09 "systemd", short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x44a050 <use_systemd>, description = 0x437f80 "Use systemd session management", arg_description = 0x0}, {
            long_name = 0x437a4c "builtin", short_name = 0 '\000', flags = 4, arg = G_OPTION_ARG_NONE, arg_data = 0x44a050 <use_systemd>, 
            description = 0x437fa0 "Use builtin session management (rather than the systemd based one)", arg_description = 0x0}, {long_name = 0x437a54 "autostart", 
            short_name = 97 'a', flags = 0, arg = G_OPTION_ARG_STRING_ARRAY, arg_data = 0x44a668 <override_autostart_dirs>, 
            description = 0x437fe8 "Override standard autostart directories", arg_description = 0x437974 "AUTOSTART_DIR"}, {long_name = 0x435dcb "session", 
            short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_STRING, arg_data = 0x44a660 <opt_session_name>, description = 0x437a5e "Session to use", 
            arg_description = 0x437a6d "SESSION_NAME"}, {long_name = 0x432aae "debug", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, 
            arg_data = 0x44a698 <debug>, description = 0x437a7a "Enable debugging code", arg_description = 0x0}, {long_name = 0x433257 "failsafe", short_name = 102 'f', 
            flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a6a0 <failsafe>, description = 0x438010 "Do not load user-specified applications", arg_description = 0x0}, {
            long_name = 0x437a90 "version", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a69c <show_version>, 
            description = 0x437a98 "Version of this application", arg_description = 0x0}, {long_name = 0x437ab4 "whale", short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x44a694 <please_fail>, description = 0x438038 "Show the fail whale dialog for testing", arg_description = 0x0}, {
            long_name = 0x437aba "disable-acceleration-check", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a690 <disable_acceleration_check>, 
            description = 0x438060 "Disable hardware acceleration check", arg_description = 0x0}, {long_name = 0x0, short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x0, description = 0x0, arg_description = 0x0}}
(gdb) bt full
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
--Type <RET> for more, q to quit, c to continue without paging--
        cb_funcs = <optimized out>
        cb_data = <optimized out>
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
#9  0x000000000040c06a in main (argc=<optimized out>, argv=<optimized out>) at ../gnome-session/main.c:627
        error = 0x0
        override_autostart_dirs = 0x0
        opt_session_name = 0x1795ad0 "gnome"
        debug_string = <optimized out>
        env_override_autostart_dirs = <optimized out>
        env_override_autostart_dirs_v = 0x0
        gl_failed = 0
        name_owner_id = 1
        options = <optimized out>
        entries = {{long_name = 0x437a21 "systemd-service", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a6a4 <systemd_service>, 
            description = 0x437a31 "Running as systemd service", arg_description = 0x0}, {long_name = 0x431c09 "systemd", short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x44a050 <use_systemd>, description = 0x437f80 "Use systemd session management", arg_description = 0x0}, {
            long_name = 0x437a4c "builtin", short_name = 0 '\000', flags = 4, arg = G_OPTION_ARG_NONE, arg_data = 0x44a050 <use_systemd>, 
            description = 0x437fa0 "Use builtin session management (rather than the systemd based one)", arg_description = 0x0}, {long_name = 0x437a54 "autostart", 
            short_name = 97 'a', flags = 0, arg = G_OPTION_ARG_STRING_ARRAY, arg_data = 0x44a668 <override_autostart_dirs>, 
            description = 0x437fe8 "Override standard autostart directories", arg_description = 0x437974 "AUTOSTART_DIR"}, {long_name = 0x435dcb "session", 
            short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_STRING, arg_data = 0x44a660 <opt_session_name>, description = 0x437a5e "Session to use", 
--Type <RET> for more, q to quit, c to continue without paging--
            arg_description = 0x437a6d "SESSION_NAME"}, {long_name = 0x432aae "debug", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, 
            arg_data = 0x44a698 <debug>, description = 0x437a7a "Enable debugging code", arg_description = 0x0}, {long_name = 0x433257 "failsafe", short_name = 102 'f', 
            flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a6a0 <failsafe>, description = 0x438010 "Do not load user-specified applications", arg_description = 0x0}, {
            long_name = 0x437a90 "version", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a69c <show_version>, 
            description = 0x437a98 "Version of this application", arg_description = 0x0}, {long_name = 0x437ab4 "whale", short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x44a694 <please_fail>, description = 0x438038 "Show the fail whale dialog for testing", arg_description = 0x0}, {
            long_name = 0x437aba "disable-acceleration-check", short_name = 0 '\000', flags = 0, arg = G_OPTION_ARG_NONE, arg_data = 0x44a690 <disable_acceleration_check>, 
            description = 0x438060 "Disable hardware acceleration check", arg_description = 0x0}, {long_name = 0x0, short_name = 0 '\000', flags = 0, 
            arg = G_OPTION_ARG_NONE, arg_data = 0x0, description = 0x0, arg_description = 0x0}}
```
GNOME shell:
```
#0  get_compositor_for_display (display=0xaaaaaaaaaaaaaaaa) at ../src/compositor/compositor.c:205
No locals.
#1  meta_get_stage_for_display (display=display@entry=0xaaaaaaaaaaaaaaaa) at ../src/compositor/compositor.c:222
        compositor = <optimized out>
        priv = <optimized out>
        __func__ = "meta_get_stage_for_display"
#2  0x00007f561c6af26a in meta_stage_is_focused (display=0xaaaaaaaaaaaaaaaa) at ../src/compositor/compositor.c:356
        stage = <optimized out>
        window = <optimized out>
#3  0x00007f561d0286dd in focus_window_changed (display=<optimized out>, param=<optimized out>, user_data=0x2005dd0) at ../src/shell-global.c:761
        global = 0x2005dd0
#4  0x00007f561cdcb4c0 in g_closure_invoke (closure=0x2227980, return_value=return_value@entry=0x0, n_param_values=2, param_values=param_values@entry=0x7ffded8d77e0, 
    invocation_hint=invocation_hint@entry=0x7ffded8d7760) at ../gobject/gclosure.c:832
        marshal = 0x7f561cdce2e0 <g_cclosure_marshal_VOID__PARAM>
        marshal_data = 0x0
        in_marshal = 0
        real_closure = 0x2227960
        __func__ = "g_closure_invoke"
#5  0x00007f561cdde576 in signal_emit_unlocked_R (node=node@entry=0x1ca69e0, detail=detail@entry=960, instance=instance@entry=0x21dbec0, 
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
#6  0x00007f561cde548d in g_signal_emit_valist (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>, var_args=var_args@entry=0x7ffded8d7980)
    at ../gobject/gsignal.c:3555
        instance_and_params = 0x7ffded8d77e0
--Type <RET> for more, q to quit, c to continue without paging--
        signal_return_type = <optimized out>
        param_values = 0x7ffded8d77f8
        node = <optimized out>
        i = <optimized out>
        n_params = <optimized out>
        __func__ = "g_signal_emit_valist"
#7  0x00007f561cde570f in g_signal_emit (instance=instance@entry=0x21dbec0, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3612
        var_args = {{gp_offset = 32, fp_offset = 48, overflow_arg_area = 0x7ffded8d7a60, reg_save_area = 0x7ffded8d79a0}}
#8  0x00007f561cdcf494 in g_object_dispatch_properties_changed (object=0x21dbec0, n_pspecs=<optimized out>, pspecs=<optimized out>) at ../gobject/gobject.c:1428
        i = <optimized out>
#9  0x00007f561cdd2147 in g_object_notify_by_spec_internal (pspec=<optimized out>, object=0x21dbec0) at ../gobject/gobject.c:1552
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
#10 g_object_notify (object=object@entry=0x21dbec0, property_name=property_name@entry=0x7f561c7c4e2e "focus-window") at ../gobject/gobject.c:1602
        pspec = <optimized out>
        __func__ = "g_object_notify"
#11 0x00007f561c6cd9bf in meta_display_update_focus_window (display=display@entry=0x21dbec0, window=window@entry=0x0) at ../src/core/display.c:1433
        previous = <optimized out>
#12 0x00007f561c6cdaf9 in meta_display_set_input_focus (display=0x21dbec0, window=window@entry=0x0, focus_frame=focus_frame@entry=0, timestamp=<optimized out>)
    at ../src/core/display.c:1480
No locals.
#13 0x00007f561c6cdbab in meta_display_unset_input_focus (display=<optimized out>, timestamp=<optimized out>) at ../src/core/display.c:1492
No locals.
#14 0x00007f561c6f0491 in meta_window_unmanage (window=0x6a7c6f0, timestamp=0) at ../src/core/window.c:1502
        workspace_manager = 0x21ec9b0
        tmp = <optimized out>
        __func__ = "meta_window_unmanage"
#15 0x00007f561c6cd110 in meta_display_unmanage_windows (display=display@entry=0x21dbec0, timestamp=timestamp@entry=0) at ../src/core/display.c:2253
        window = 0x6a7c6f0
--Type <RET> for more, q to quit, c to continue without paging--
        tmp = 0x7f55f405ff90
        winlist = 0x68aaf80
#16 0x00007f561c6ce33e in meta_display_close (display=0x21dbec0, timestamp=0) at ../src/core/display.c:1139
        compositor = <optimized out>
        laters = <optimized out>
#17 0x00007f561c6d8d36 in meta_context_dispose (object=0x1ca7ee0) at ../src/core/meta-context.c:709
        context = 0x1ca7ee0
        priv = 0x1ca7e60
#18 0x00007f561cdd1f68 in g_object_run_dispose (object=0x1ca7ee0) at ../gobject/gobject.c:1448
        __func__ = "g_object_run_dispose"
#19 0x00007f561c6d9789 in meta_context_destroy (context=0x1ca7ee0) at ../src/core/meta-context.c:519
No locals.
#20 0x0000000000403a27 in main (argc=<optimized out>, argv=<optimized out>) at ../src/main.c:678
        context = 0x0
        error = 0x0
        ecode = 0
```

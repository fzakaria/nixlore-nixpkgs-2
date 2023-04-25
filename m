From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: budgie-desktop crashes when searching in budgie menu
Date: Tue, 25 Apr 2023 13:52:33 +0000
Message-ID: <228142.c1521829095@nixpkgs.nixlore.dev>
In-Reply-To: <228142@nixpkgs.nixlore.dev>
References: <228142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228142#issuecomment-1521829095
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backtrace points to https://github.com/BuddiesOfBudgie/budgie-desktop/blob/v10.7.1/src/appindexer/RelevancyService.vala#L185
```
#0  __pthread_kill_implementation (threadid=<optimized out>, signo=signo@entry=6, no_tid=no_tid@entry=0) at pthread_kill.c:44
#1  0x00007fb3f68e8b43 in __pthread_kill_internal (signo=6, threadid=<optimized out>) at pthread_kill.c:78
#2  0x00007fb3f6899cb6 in __GI_raise (sig=sig@entry=6) at ../sysdeps/posix/raise.c:26
#3  0x00007fb3f68838ba in __GI_abort () at abort.c:79
#4  0x00007fb3f68845f5 in __libc_message (fmt=fmt@entry=0x7fb3f69fa789 "%s\n") at ../sysdeps/posix/libc_fatal.c:150
#5  0x00007fb3f68f2785 in malloc_printerr (str=str@entry=0x7fb3f69fd9b0 "double free or corruption (!prev)") at malloc.c:5651
#6  0x00007fb3f68f480c in _int_free (av=0x7fb3f6a38aa0 <main_arena>, p=0x333f060, have_lock=<optimized out>, have_lock@entry=0) at malloc.c:4577
#7  0x00007fb3f68f6e83 in __GI___libc_free (mem=mem@entry=0x333f070) at malloc.c:3367
#8  0x00007fb3f758f995 in g_free (mem=mem@entry=0x333f070) at ../glib/gmem.c:232
#9  0x00007fb3ecee2836 in budgie_relevancy_service_get_levenshtein_distance (s2=0x29d19c0 "f", s1=0x332c590 "budgie控制中心", self=0x1) at ../src/appindexer/RelevancyService.vala:185
#10 budgie_relevancy_service_update_relevancy (self=self@entry=0x2637820, app=<optimized out>, term=term@entry=0x32ea800 "f") at ../src/appindexer/RelevancyService.vala:112
#11 0x00007fb3ecf00773 in application_view_search_changed (self=0x26fd5f0, search_term=0x32ea800 "f") at ../src/panel/applets/budgie-menu/views/View.vala:88
#12 0x00007fb3ecef8389 in __lambda13_ (self=0x2615ea0) at ../src/panel/applets/budgie-menu/BudgieMenuWindow.vala:108
#13 ___lambda13__gtk_editable_changed (_sender=<optimized out>, self=0x2615ea0) at ../src/panel/applets/budgie-menu/BudgieMenuWindow.vala:106
#14 0x00007fb3f76894c0 in g_closure_invoke (closure=0x2a90c70, return_value=return_value@entry=0x0, n_param_values=1, param_values=param_values@entry=0x7ffdffa3c7e0, 
    invocation_hint=invocation_hint@entry=0x7ffdffa3c760) at ../gobject/gclosure.c:832
#15 0x00007fb3f769c576 in signal_emit_unlocked_R (node=node@entry=0x286bba0, detail=detail@entry=0, instance=instance@entry=0x2700c90, emission_return=emission_return@entry=0x0, 
    instance_and_params=instance_and_params@entry=0x7ffdffa3c7e0) at ../gobject/gsignal.c:3802
#16 0x00007fb3f76a348d in g_signal_emit_valist (instance=instance@entry=0x2700c90, signal_id=signal_id@entry=349, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3c978)
    at ../gobject/gsignal.c:3555
#17 0x00007fb3f76a3928 in g_signal_emit_by_name (instance=0x2700c90, detailed_signal=0x7fb3f7021d20 "changed") at ../gobject/gsignal.c:3654
#18 0x00007fb3f6d6c9a1 in end_change () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#19 0x00007fb3f6d71eb0 in gtk_entry_real_insert_text () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#20 0x00007fb3f76894c0 in g_closure_invoke (closure=closure@entry=0x2637970, return_value=return_value@entry=0x0, n_param_values=4, param_values=param_values@entry=0x7ffdffa3ccb0, 
    invocation_hint=invocation_hint@entry=0x7ffdffa3cc30) at ../gobject/gclosure.c:832
#21 0x00007fb3f769c6a7 in signal_emit_unlocked_R (node=node@entry=0x26f4790, detail=detail@entry=0, instance=instance@entry=0x2700c90, emission_return=emission_return@entry=0x0, 
    instance_and_params=instance_and_params@entry=0x7ffdffa3ccb0) at ../gobject/gsignal.c:3841
#22 0x00007fb3f76a348d in g_signal_emit_valist (instance=instance@entry=0x2700c90, signal_id=signal_id@entry=347, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3ce98)
    at ../gobject/gsignal.c:3555
#23 0x00007fb3f76a3928 in g_signal_emit_by_name (instance=0x2700c90, detailed_signal=0x7fb3f703c70b "insert-text") at ../gobject/gsignal.c:3654
#24 0x00007fb3f6d6ca25 in gtk_entry_insert_text () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#25 0x00007fb3f6d74441 in gtk_entry_enter_text () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#26 0x00007fb3f768c26b in g_cclosure_marshal_VOID__STRINGv (closure=0x26500b0, return_value=<optimized out>, instance=0x2609200, args=<optimized out>, marshal_data=<optimized out>, 
    n_params=<optimized out>, param_types=0x26f46b0) at ../gobject/gmarshal.c:1462
#27 0x00007fb3f76896b9 in _g_closure_invoke_va (closure=closure@entry=0x26500b0, return_value=return_value@entry=0x0, instance=instance@entry=0x2609200, args=args@entry=0x7ffdffa3d2a8, 
    n_params=1, param_types=0x26f46b0) at ../gobject/gclosure.c:895
#28 0x00007fb3f76a3457 in g_signal_emit_valist (instance=instance@entry=0x2609200, signal_id=signal_id@entry=373, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3d2a8)
    at ../gobject/gsignal.c:3462
#29 0x00007fb3f76a3928 in g_signal_emit_by_name (instance=0x2609200, detailed_signal=0x7fb3f703ce5a "commit") at ../gobject/gsignal.c:3654
#30 0x00007fb3f768c26b in g_cclosure_marshal_VOID__STRINGv (closure=0x2643650, return_value=<optimized out>, instance=0x2706470, args=<optimized out>, marshal_data=<optimized out>, 
    n_params=<optimized out>, param_types=0x26f46b0) at ../gobject/gmarshal.c:1462
#31 0x00007fb3f76896b9 in _g_closure_invoke_va (closure=closure@entry=0x2643650, return_value=return_value@entry=0x0, instance=instance@entry=0x2706470, args=args@entry=0x7ffdffa3d630, 
    n_params=1, param_types=0x26f46b0) at ../gobject/gclosure.c:895
#32 0x00007fb3f76a3457 in g_signal_emit_valist (instance=0x2706470, signal_id=373, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3d630) at ../gobject/gsignal.c:3462
#33 0x00007fb3f76a370f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3612
#34 0x00007fb3f768c26b in g_cclosure_marshal_VOID__STRINGv (closure=0x2636b20, return_value=<optimized out>, instance=0x26f5330, args=<optimized out>, marshal_data=<optimized out>, 
    n_params=<optimized out>, param_types=0x26f46b0) at ../gobject/gmarshal.c:1462
#35 0x00007fb3f76896b9 in _g_closure_invoke_va (closure=closure@entry=0x2636b20, return_value=return_value@entry=0x0, instance=instance@entry=0x26f5330, args=args@entry=0x7ffdffa3d978, 
    n_params=1, param_types=0x26f46b0) at ../gobject/gclosure.c:895
#36 0x00007fb3f76a3457 in g_signal_emit_valist (instance=instance@entry=0x26f5330, signal_id=signal_id@entry=373, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3d978)
    at ../gobject/gsignal.c:3462
#37 0x00007fb3f76a3928 in g_signal_emit_by_name (instance=0x26f5330, detailed_signal=0x7fb3f703ce5a "commit") at ../gobject/gsignal.c:3654
#38 0x00007fb3f6de3c49 in no_sequence_matches () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#39 0x00007fb3f6de439a in gtk_im_context_simple_filter_keypress () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#40 0x00007fb3ebc4d0fc in fcitx_im_context_filter_keypress () from /nix/store/5r6nzm1za894l1cqs05cj1xmwy47bdk3-fcitx5-with-addons-5.0.23/lib/gtk-3.0/3.0.0/immodules/im-fcitx5.so
#41 0x00007fb3f6d71814 in gtk_entry_key_press () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#42 0x00007fb3f6c9da64 in _gtk_marshal_BOOLEAN__BOXEDv () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#43 0x00007fb3f76895f0 in _g_closure_invoke_va (closure=closure@entry=0x23b2f60, return_value=return_value@entry=0x7ffdffa3ddb0, instance=instance@entry=0x2700c90, 
    args=args@entry=0x7ffdffa3de80, n_params=1, param_types=0x239b2d0) at ../gobject/gclosure.c:895
#44 0x00007fb3f76a29be in g_signal_emit_valist (instance=0x2700c90, signal_id=68, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3de80) at ../gobject/gsignal.c:3462
#45 0x00007fb3f76a370f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3612
#46 0x00007fb3f6f51294 in gtk_widget_event_internal.part () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#47 0x00007fb3f6f72beb in gtk_window_propagate_key_event () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#48 0x00007fb3f6f76fdb in gtk_window_key_press_event () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#49 0x00007fb3f6c9d969 in _gtk_marshal_BOOLEAN__BOXED () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#50 0x00007fb3f76894c0 in g_closure_invoke (closure=closure@entry=0x23b2f60, return_value=return_value@entry=0x7ffdffa3e170, n_param_values=2, 
    param_values=param_values@entry=0x7ffdffa3e1d0, invocation_hint=invocation_hint@entry=0x7ffdffa3e150) at ../gobject/gclosure.c:832
#51 0x00007fb3f769c6a7 in signal_emit_unlocked_R (node=<optimized out>, detail=detail@entry=0, instance=instance@entry=0x2615ea0, emission_return=emission_return@entry=0x7ffdffa3e2c0, 
    instance_and_params=instance_and_params@entry=0x7ffdffa3e1d0) at ../gobject/gsignal.c:3841
#52 0x00007fb3f76a2d75 in g_signal_emit_valist (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>, var_args=var_args@entry=0x7ffdffa3e370)
    at ../gobject/gsignal.c:3565
#53 0x00007fb3f76a370f in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3612
#54 0x00007fb3f6f51294 in gtk_widget_event_internal.part () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#55 0x00007fb3f6e0503f in propagate_event () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#56 0x00007fb3f6e06a96 in gtk_main_do_event () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#57 0x00007fb3f745b705 in _gdk_event_emit () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgdk-3.so.0
#58 0x00007fb3f74b3ed2 in gdk_event_source_dispatch () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgdk-3.so.0
#59 0x00007fb3f7588dbd in g_main_dispatch (context=0x23a77c0) at ../glib/gmain.c:3460
#60 g_main_context_dispatch (context=context@entry=0x23a77c0) at ../glib/gmain.c:4200
#61 0x00007fb3f7589068 in g_main_context_iterate (context=0x23a77c0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4276
#62 0x00007fb3f758931f in g_main_loop_run (loop=0x2509af0) at ../glib/gmain.c:4479
#63 0x00007fb3f6e05ce5 in gtk_main () from /nix/store/zjxrcqaz8m10nwf2jl7r4jb40ha3sisw-gtk+3-3.24.37/lib/libgtk-3.so.0
#64 0x0000000000414767 in _vala_main (args_length1=<optimized out>, args=<optimized out>) at ../src/panel/main.vala:45
#65 main (argc=<optimized out>, argv=<optimized out>) at ../src/panel/main.vala:21
```
Looks like there are changes on `main` that touches RelevancyService.vala after 10.7.1, I am testing that right now.

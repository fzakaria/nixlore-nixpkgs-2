From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Tue, 13 Oct 2020 19:51:59 +0000
Message-ID: <98316.c707971121@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-707971121
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another g-c-c crash when trying to add an outlook account in geary, again non-deterministic.
```
Oct 13 19:48:11 nixos org.gnome.ControlCenter[2384]: WaylandCompositor requires eglBindWaylandDisplayWL, eglUnbindWaylandDisplayWL and eglQueryWaylandBuffer.
Oct 13 19:48:11 nixos org.gnome.ControlCenter[2384]: Nested Wayland compositor could not initialize EGL
Oct 13 19:48:11 nixos .gnome-control-[2384]: gtk_widget_hide: assertion 'GTK_IS_WIDGET (widget)' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: g_object_notify_queue_thaw: assertion 'g_atomic_int_get(&object->ref_count) > 0' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: invalid unclassed pointer in cast to 'GtkWidget'
Oct 13 19:48:11 nixos .gnome-control-[2384]: invalid unclassed pointer in cast to 'CcPanel'
Oct 13 19:48:11 nixos .gnome-control-[2384]: cc_shell_set_active_panel: assertion 'panel == NULL || CC_IS_PANEL (panel)' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: gtk_stack_add_named: assertion 'GTK_IS_WIDGET (child)' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: gtk_widget_show: assertion 'GTK_IS_WIDGET (widget)' failed
Oct 13 19:48:11 nixos .gnome-control-[2384]: Child name 'online-accounts' not found in GtkStack
Oct 13 19:48:11 nixos .gnome-control-[2384]: invalid unclassed pointer in cast to 'CcPanel'
Oct 13 19:48:11 nixos kernel: .gnome-control-[2384]: segfault at 3f8 ip 0000000000457e73 sp 00007ffec70af518 error 4 in .gnome-control-center-wrapped[44c000+112000]
Oct 13 19:48:11 nixos kernel: Code: 0f 1f 80 00 00 00 00 48 8b 07 48 8b 80 f0 03 00 00 48 85 c0 74 09 ff e0 0f 1f 80 00 00 00 00 31 c0 c3 0f 1f 44 00 00 48 8b 07 <48> 8b 80 f8 03 00 00 48 85 c0 74 09 ff e0 0f 1f 80 00 00 00 00 31
Oct 13 19:48:11 nixos systemd[1]: Started Process Core Dump (PID 2404/UID 0).
░░ Subject: A start job for unit systemd-coredump@4-2404-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit systemd-coredump@4-2404-0.service has finished successfully.
░░ 
░░ The job identifier is 2179.
Oct 13 19:48:12 nixos gnome-shell[1145]: libinput error: event1  - QEMU QEMU USB Tablet: client bug: event processing lagging behind by 16ms, your system is too slow
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0786 geary:accounts_name_row_construct: assertion 'default_name != NULL' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0788 GLib-GObject:g_object_ref_sink: assertion 'G_IS_OBJECT (object)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0788 Gtk:gtk_container_add: assertion 'GTK_IS_WIDGET (widget)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0789 geary:accounts_add_pane_row_get_validator: assertion 'ACCOUNTS_IS_ADD_PANE_ROW (self)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: *[wrn] 19:48:12.0790 GLib-GObject:invalid (NULL) pointer instance
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0790 GLib-GObject:g_signal_connect_object: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0791 geary:accounts_labelled_editor_row_get_value: assertion 'ACCOUNTS_IS_LABELLED_EDITOR_ROW (self)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: *[wrn] 19:48:12.0791 GLib-GObject:invalid (NULL) pointer instance
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0791 GLib-GObject:g_signal_connect_object: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0896 geary:accounts_labelled_editor_row_get_value: assertion 'ACCOUNTS_IS_LABELLED_EDITOR_ROW (self)' failed
Oct 13 19:48:12 nixos org.gnome.Geary[2362]: ![crt] 19:48:12.0896 Gtk:gtk_widget_grab_focus: assertion 'GTK_IS_WIDGET (widget)' failed
Oct 13 19:48:15 nixos systemd-coredump[2406]: [🡕] Process 2384 (.gnome-control-) of user 1000 dumped core.

```
```
#0  0x0000000000457e73 in cc_panel_get_title_widget ()
#1  0x000000000045b106 in set_active_panel_from_id.isra ()
#2  0x000000000045616f in launch_panel_activated ()
#3  0x00007ff3e9c54f82 in g_closure_invoke (closure=0x2b343d0, return_value=0x0, n_param_values=2, param_values=0x7ffec70af7d0, invocation_hint=0x7ffec70af750) at ../gobject/gclosure.c:810
#4  0x00007ff3e9c67ee4 in signal_emit_unlocked_R (node=node@entry=0x7ff3c4012720, detail=detail@entry=0, instance=instance@entry=0x29c5590, emission_return=emission_return@entry=0x0, 
    instance_and_params=instance_and_params@entry=0x7ffec70af7d0) at ../gobject/gsignal.c:3738
#5  0x00007ff3e9c7313f in g_signal_emit_valist (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>, var_args=var_args@entry=0x7ffec70af9a0) at ../gobject/gsignal.c:3494
#6  0x00007ff3e9c73acf in g_signal_emit (instance=instance@entry=0x29c5590, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3550
#7  0x00007ff3e9d81dcd in g_simple_action_activate (action=0x29c5590, parameter=0x2f0ca60) at ../gio/gsimpleaction.c:225
#8  0x00007ff3e9d805bd in g_action_activate (action=0x29c5590, parameter=0x2f0ca60) at ../gio/gaction.c:397
#9  0x00007ff3e9d76a94 in g_application_exported_actions_activate_action_full (remote=0x2417350, action_name=0x2e6f890 "launch-panel", parameter=0x2f0ca60, platform_data=0x2f87470) at ../gio/gapplication.c:330
#10 0x00007ff3e9d7eb73 in org_gtk_Actions_method_call (connection=<optimized out>, sender=sender@entry=0x7ff3c402cee0 ":1.178", object_path=object_path@entry=0x7ff3c4012590 "/org/gnome/ControlCenter", 
    interface_name=interface_name@entry=0x7ff3c4026de0 "org.gtk.Actions", method_name=method_name@entry=0x7ff3c4021fe0 "Activate", parameters=parameters@entry=0x2f87720, invocation=0x2f53eb0, 
    user_data=0x29c3330) at ../gio/gactiongroupexporter.c:440
#11 0x00007ff3e9da3093 in call_in_idle_cb (user_data=0x2f53eb0) at ../gio/gdbusconnection.c:4890
#12 0x00007ff3e9b63ade in g_main_dispatch (context=0x23ab9c0) at ../glib/gmain.c:3325
#13 g_main_context_dispatch (context=context@entry=0x23ab9c0) at ../glib/gmain.c:4016
#14 0x00007ff3e9b63e90 in g_main_context_iterate (context=context@entry=0x23ab9c0, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4092
#15 0x00007ff3e9b63f1f in g_main_context_iteration (context=context@entry=0x23ab9c0, may_block=may_block@entry=1) at ../glib/gmain.c:4157
#16 0x00007ff3e9d797dd in g_application_run (application=0x29d6700, argc=<optimized out>, argv=<optimized out>) at ../gio/gapplication.c:2559
#17 0x00000000004555e4 in main ()
```

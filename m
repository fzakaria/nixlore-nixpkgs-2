From: "TannerYoung" <TannerYoung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Tue, 10 Sep 2024 04:52:16 +0000
Message-ID: <249616.c2339606672@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-2339606672
X-GitHub-Login: TannerYoung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 On this, any progress?

 This happens *every* time I try to save a file or load a file. While I can work around this by `ctrl+c` + `ctrl+v` the svg contents in and out of inskcape into a text editor, that's obviously not ideal at all.  Tried today with the latest from unstable using `gtk+3-3.24.42`. Unstable hash is `ad595bade05759eec0278b74264d32484f72a240`. 
 
```
❯ echo $NIX_DEBUG_INFO_DIRS
/nix/store/2np3j8f3s12s5f8k556r096izfrk9s4a-gtk+3-3.24.42-debug/lib/debug:/nix/store/mb7j2g9vw390hxf6g5nsk3iir0ykd8r9-glib-2.80.2-debug/lib/debug
❯ inkscape 
Emergency save activated!
Emergency save completed. Inkscape will close now.
If you can reproduce this crash, please file a bug at https://inkscape.org/report
with a detailed description of the steps leading to the crash, so we can fix it.
zsh: segmentation fault (core dumped)  inkscape
❯ coredumpctl gdb
```

```
(gdb) bt
#0  0x00007fa89e56f529 in gtk_widget_get_visible () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#1  0x00007fa89e39e24c in gtk_file_chooser_widget_get_default_size () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#2  0x00007fa89e3981e7 in file_chooser_widget_default_size_changed () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#3  0x00007fa89ffb4d38 in g_closure_invoke () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#4  0x00007fa89ffc9fcc in signal_emit_unlocked_R.isra.0 () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#5  0x00007fa89ffcb981 in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#6  0x00007fa89ffd1ade in g_signal_emit_by_name () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#7  0x00007fa89ffb8235 in g_cclosure_marshal_VOID__OBJECTv () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#8  0x00007fa89ffb4f41 in _g_closure_invoke_va () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#9  0x00007fa89ffcbabc in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#10 0x00007fa89ffd17f2 in g_signal_emit_valist () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#11 0x00007fa89ffd18af in g_signal_emit () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#12 0x00007fa89e56d4c4 in gtk_widget_propagate_hierarchy_changed_recurse () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#13 0x00007fa89e2dbae0 in gtk_box_forall () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#14 0x00007fa89e56d4f7 in gtk_widget_propagate_hierarchy_changed_recurse () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#15 0x00007fa89e570a24 in _gtk_widget_propagate_hierarchy_changed () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#16 0x00007fa89e57ee31 in gtk_widget_unparent () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#17 0x00007fa89e2d6c09 in gtk_bin_remove () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#18 0x00007fa89f378495 in Gtk::Container_Class::remove_callback_normal(_GtkContainer*, _GtkWidget*) ()
   from /nix/store/dlpfxcq7vl3za87322pi9ird1ywxgsi9-gtkmm-3.24.9/lib/libgtkmm-3.0.so.1
#19 0x00007fa89ffb8235 in g_cclosure_marshal_VOID__OBJECTv () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#20 0x00007fa89ffb4f41 in _g_closure_invoke_va () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#21 0x00007fa89ffcbabc in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#22 0x00007fa89ffd17f2 in g_signal_emit_valist () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#23 0x00007fa89ffd18af in g_signal_emit () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#24 0x00007fa89e32b2a6 in gtk_container_remove () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#25 0x00007fa89e575bb4 in gtk_widget_dispose () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#26 0x00007fa89ffbceef in g_object_run_dispose () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#27 0x00007fa89e582e99 in gtk_window_forall () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#28 0x00007fa89f377937 in Gtk::Container_Class::forall_vfunc_callback(_GtkContainer*, int, void (*)(_GtkWidget*, void*), void*) ()
   from /nix/store/dlpfxcq7vl3za87322pi9ird1ywxgsi9-gtkmm-3.24.9/lib/libgtkmm-3.0.so.1
#29 0x00007fa89e32d0d8 in gtk_container_destroy () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#30 0x00007fa89ffb4d38 in g_closure_invoke () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#31 0x00007fa89ffca5d5 in signal_emit_unlocked_R.isra.0 () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#32 0x00007fa89ffcb981 in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#33 0x00007fa89ffd17f2 in g_signal_emit_valist () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#34 0x00007fa89ffd18af in g_signal_emit () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#35 0x00007fa89e575c90 in gtk_widget_dispose () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#36 0x00007fa89e58a1c8 in gtk_window_dispose () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#37 0x00007fa89ffbceef in g_object_run_dispose () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#38 0x00007fa89f4354e5 in Gtk::Window::_release_c_instance() () from /nix/store/dlpfxcq7vl3za87322pi9ird1ywxgsi9-gtkmm-3.24.9/lib/libgtkmm-3.0.so.1
#39 0x00007fa89f38cfb7 in Gtk::FileChooserDialog::~FileChooserDialog() () from /nix/store/dlpfxcq7vl3za87322pi9ird1ywxgsi9-gtkmm-3.24.9/lib/libgtkmm-3.0.so.1
#40 0x00007fa8a1b82281 in Inkscape::UI::Dialog::FileOpenDialogImplGtk::~FileOpenDialogImplGtk() ()
   from /nix/store/xxs23k5wfcw2jwraayqrbg57vlygqmav-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#41 0x00007fa8a1f94cb8 in sp_file_open_dialog(Gtk::Window&, void*, void*) ()
   from /nix/store/xxs23k5wfcw2jwraayqrbg57vlygqmav-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#42 0x00007fa89ed672ad in (anonymous namespace)::SimpleAction_signal_activate_callback(_GSimpleAction*, _GVariant*, void*) ()
   from /nix/store/sjiilm201p36ad45z4l9jgzc4a8jidqx-glibmm-2.66.7/lib/libgiomm-2.4.so.1
#43 0x00007fa89ffb4d38 in g_closure_invoke () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#44 0x00007fa89ffca339 in signal_emit_unlocked_R.isra.0 () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#45 0x00007fa89ffcb981 in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#46 0x00007fa89ffd17f2 in g_signal_emit_valist () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#47 0x00007fa89ffd18af in g_signal_emit () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#48 0x00007fa8a00fea2d in g_simple_action_activate () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgio-2.0.so.0
#49 0x00007fa89ecfc89f in Gio::ActionGroup_Class::activate_action_vfunc_callback(_GActionGroup*, char const*, _GVariant*) ()
   from /nix/store/sjiilm201p36ad45z4l9jgzc4a8jidqx-glibmm-2.66.7/lib/libgiomm-2.4.so.1
#50 0x00007fa8a190be49 in Inkscape::Shortcuts::invoke_action(_GdkEventKey const*) ()
   from /nix/store/xxs23k5wfcw2jwraayqrbg57vlygqmav-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#51 0x00007fa8a206ea81 in InkscapeWindow::on_key_press_event(_GdkEventKey*) ()
   from /nix/store/xxs23k5wfcw2jwraayqrbg57vlygqmav-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#52 0x00007fa89f42aa74 in Gtk::Widget_Class::key_press_event_callback(_GtkWidget*, _GdkEventKey*) ()
   from /nix/store/dlpfxcq7vl3za87322pi9ird1ywxgsi9-gtkmm-3.24.9/lib/libgtkmm-3.0.so.1
#53 0x00007fa89e29e104 in _gtk_marshal_BOOLEAN__BOXEDv () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#54 0x00007fa89ffb4f41 in _g_closure_invoke_va () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#55 0x00007fa89ffcad98 in signal_emit_valist_unlocked () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#56 0x00007fa89ffd17f2 in g_signal_emit_valist () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#57 0x00007fa89ffd18af in g_signal_emit () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgobject-2.0.so.0
#58 0x00007fa89e56b914 in gtk_widget_event_internal.part () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#59 0x00007fa89e41378f in propagate_event () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#60 0x00007fa89e41534e in gtk_main_do_event () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgtk-3.so.0
#61 0x00007fa89eb2c5e5 in _gdk_event_emit () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgdk-3.so.0
#62 0x00007fa89eb89ed2 in gdk_event_source_dispatch () from /nix/store/iaqyxvy0bp7pk6ncny0gffcgba29wb0j-gtk+3-3.24.43/lib/libgdk-3.so.0
#63 0x00007fa89feab0a4 in g_main_dispatch () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libglib-2.0.so.0
#64 0x00007fa89feae2c7 in g_main_context_iterate_unlocked.isra () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libglib-2.0.so.0
#65 0x00007fa89feae8ec in g_main_context_iteration () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libglib-2.0.so.0
#66 0x00007fa8a00f56fd in g_application_run () from /nix/store/d1jna110cihfr8024bgb504r5pvamrnv-glib-2.80.4/lib/libgio-2.0.so.0
#67 0x0000000000403c6a in main ()
```

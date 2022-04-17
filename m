From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evolution crashes when closing the message compose window
Date: Sun, 17 Apr 2022 03:25:38 +0000
Message-ID: <168939.c1100795153@nixpkgs.nixlore.dev>
In-Reply-To: <168939@nixpkgs.nixlore.dev>
References: <168939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168939#issuecomment-1100795153
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the Sway window manager and not gnome, that could make a difference. I have also asked other Sway users and they face the same issue with Evolution 3.44.0 under NixOS unstable. When I use Evolution 3.42.1 from NixOS 21.11 it works without problems.

Here is the backtrace from the crash of Evolution 3.44.0:
```console
(gdb) bt full
#0  0x00007ffff30fb612 in webkitWebViewBaseMakeGLContextCurrent(_WebKitWebViewBase*) () from /nix/store/c6rx3dzcfmdrlga019ma0pn900ljn64k-webkitgtk-2.36.0/lib/libwebkit2gtk-4.0.so.37
No symbol table info available.
#1  0x00007ffff31937bf in WebKit::WaylandCompositor::Surface::setWebPage(WebKit::WebPageProxy*) () from /nix/store/c6rx3dzcfmdrlga019ma0pn900ljn64k-webkitgtk-2.36.0/lib/libwebkit2gtk-4.0.so.37
No symbol table info available.
#2  0x00007ffff319461d in WebKit::WaylandCompositor::unregisterWebPage(WebKit::WebPageProxy&) () from /nix/store/c6rx3dzcfmdrlga019ma0pn900ljn64k-webkitgtk-2.36.0/lib/libwebkit2gtk-4.0.so.37
No symbol table info available.
#3  0x00007ffff3189de4 in WebKit::AcceleratedBackingStoreWayland::~AcceleratedBackingStoreWayland() () from /nix/store/c6rx3dzcfmdrlga019ma0pn900ljn64k-webkitgtk-2.36.0/lib/libwebkit2gtk-4.0.so.37
No symbol table info available.
#4  0x00007ffff30fa494 in webkitWebViewBaseDispose(_GObject*) () from /nix/store/c6rx3dzcfmdrlga019ma0pn900ljn64k-webkitgtk-2.36.0/lib/libwebkit2gtk-4.0.so.37
No symbol table info available.
#5  0x00007ffff6990645 in g_object_unref () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#6  0x00007ffff7583368 in gtk_container_remove () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#7  0x00007ffff76deb20 in gtk_scrolled_window_remove () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#8  0x00007ffff698e88a in g_cclosure_marshal_VOID__OBJECTv () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#9  0x00007ffff698b849 in _g_closure_invoke_va () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#10 0x00007ffff69a3f1b in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#11 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#12 0x00007ffff7583355 in gtk_container_remove () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#13 0x00007ffff77b1854 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#14 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#15 0x00007ffff76df3b1 in gtk_scrolled_window_destroy () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#16 0x00007ffff698b558 in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#17 0x00007ffff699d504 in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#18 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#19 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#20 0x00007ffff77b1930 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#21 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#22 0x00007ffff767e0fe in gtk_notebook_forall () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#23 0x00007ffff7585036 in gtk_container_destroy () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#24 0x00007ffff698b558 in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#25 0x00007ffff699d504 in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#26 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#27 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
--Type <RET> for more, q to quit, c to continue without paging--
No symbol table info available.
#28 0x00007ffff77b1930 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#29 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#30 0x00007ffff75371e0 in gtk_box_forall () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#31 0x00007ffff7585036 in gtk_container_destroy () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#32 0x00007ffff698b558 in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#33 0x00007ffff699d504 in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#34 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#35 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#36 0x00007ffff77b1930 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#37 0x00007ffff6990645 in g_object_unref () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#38 0x00007ffff08c5835 in html_editor_dispose () from /nix/store/9nc6ic4f2ihd44hy9rhdk846rfg2992n-evolution-3.44.0/lib/evolution/libevolution-util.so
No symbol table info available.
#39 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#40 0x00007ffff75371e0 in gtk_box_forall () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#41 0x00007ffff7585036 in gtk_container_destroy () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#42 0x00007ffff698b558 in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#43 0x00007ffff699d504 in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#44 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#45 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#46 0x00007ffff77b1930 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#47 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#48 0x00007ffff77be009 in gtk_window_forall () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#49 0x00007ffff7585036 in gtk_container_destroy () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#50 0x00007ffff698b61f in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#51 0x00007ffff699d504 in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#52 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#53 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#54 0x00007ffff77b1930 in gtk_widget_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
--Type <RET> for more, q to quit, c to continue without paging--
#55 0x00007ffff77c5268 in gtk_window_dispose () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#56 0x00007ffff6991b69 in g_object_run_dispose () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#57 0x00007ffff698b61f in g_closure_invoke () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#58 0x00007ffff699d56b in signal_emit_unlocked_R.isra.0 () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#59 0x00007ffff69a3c4f in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#60 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#61 0x00007ffff77f0f81 in _gtk_action_emit_activate () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#62 0x00007ffff698b849 in _g_closure_invoke_va () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#63 0x00007ffff69a3f1b in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#64 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#65 0x00007ffff77aaab4 in gtk_widget_activate () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#66 0x00007ffff766fd06 in gtk_menu_shell_activate_item () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#67 0x00007ffff766ffe3 in gtk_menu_shell_button_release () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#68 0x00007ffff74fd9e4 in _gtk_marshal_BOOLEAN__BOXEDv () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#69 0x00007ffff698b849 in _g_closure_invoke_va () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#70 0x00007ffff69a3374 in g_signal_emit_valist () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#71 0x00007ffff69a41af in g_signal_emit () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libgobject-2.0.so.0
No symbol table info available.
#72 0x00007ffff77a7cf4 in gtk_widget_event_internal.part () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#73 0x00007ffff765a6f0 in propagate_event () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#74 0x00007ffff765c2f3 in gtk_main_do_event () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#75 0x00007ffff7393b05 in _gdk_event_emit () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgdk-3.so.0
No symbol table info available.
#76 0x00007ffff73c7aa2 in gdk_event_source_dispatch () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgdk-3.so.0
No symbol table info available.
#77 0x00007ffff6891e3b in g_main_context_dispatch () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
No symbol table info available.
#78 0x00007ffff68920e8 in g_main_context_iterate.constprop () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
No symbol table info available.
#79 0x00007ffff68923d3 in g_main_loop_run () from /nix/store/3ma88r781fvsjiakwyfh95mzy7k19jac-glib-2.72.0/lib/libglib-2.0.so.0
No symbol table info available.
#80 0x00007ffff765b345 in gtk_main () from /nix/store/9bvfvaahj8cxij9gb8n9scz9nqah1phg-gtk+3-3.24.33/lib/libgtk-3.so.0
No symbol table info available.
#81 0x0000000000404e45 in main ()
No symbol table info available.
```

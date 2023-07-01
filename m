From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Sat, 01 Jul 2023 09:01:22 +0000
Message-ID: <225513.c1615745117@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1615745117
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that now `Plots` works for me as well. Trying to display an image with `ImageView` results in a crash
```julia
...
julia> imshow(img)
Dict{String, Any} with 4 entries:
  "gui"         => Dict{String, Any}("window"=>GtkWindowLeaf(name="", parent, width-request=-1, height-request=-1, visible=TRUE, sensiti…
  "roi"         => Dict{String, Any}("redraw"=>ObserverFunction[ObserverFunction defined at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-…
  "annotations" => Observable(Dict{UInt64, Any}())
  "clim"        => Observable(CLim{RGB{Float64}}(RGB{Float64}(0.0,0.0,0.0), RGB{Float64}(1.0,1.0,1.0)))

julia> 
(julia:44254): Gdk-CRITICAL **: 10:53:23.518: ../gdk/wayland/gdkdisplay-wayland.c:1319: Truncating shared memory file failed: Invalid argument

[44254] signal (11.1): Segmentation fault
in expression starting at none:0
wl_proxy_marshal_constructor at /workspace/srcdir/wayland-1.21.0/build-wayland/../src/wayland-client.c:935
wl_shm_pool_create_buffer at /opt/x86_64-linux-gnu/bin/../x86_64-linux-gnu/sys-root/usr/local/include/wayland-client-protocol.h:1295 [inlined]
_gdk_wayland_display_create_shm_surface at /workspace/srcdir/gtk/build-gtk/../gdk/wayland/gdkdisplay-wayland.c:1387
gdk_wayland_window_ensure_cairo_surface at /workspace/srcdir/gtk/build-gtk/../gdk/wayland/gdkwindow-wayland.c:974
gdk_wayland_window_ref_cairo_surface at /workspace/srcdir/gtk/build-gtk/../gdk/wayland/gdkwindow-wayland.c:1003
gdk_window_ref_impl_surface at /workspace/srcdir/gtk/build-gtk/../gdk/gdkwindow.c:2838 [inlined]
gdk_window_create_similar_surface at /workspace/srcdir/gtk/build-gtk/../gdk/gdkwindow.c:10163
cairo_surface_for at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/cairo.jl:94 [inlined]
init_cairo_context at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/cairo.jl:37
notify_resize at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/cairo.jl:59
unknown function (ip: 0x7fab3012e853)
jlcapi_notify_resize_3075 at /tmp/compiled/v1.9/GtkObservables/AbPKf_UxsZQ.so (unknown line)
g_closure_invoke at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
signal_emit_unlocked_R at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gtk_widget_size_allocate_with_baseline at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwidget.c:6177
gtk_frame_allocate_border at /workspace/srcdir/gtk/build-gtk/../gtk/gtkframe.c:888
gtk_css_gadget_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkcssgadget.c:790
gtk_frame_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkframe.c:851
gtk_css_gadget_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkcssgadget.c:790
gtk_frame_size_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkframe.c:789
g_closure_invoke at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
signal_emit_unlocked_R at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gtk_widget_size_allocate_with_baseline at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwidget.c:6177
gtk_box_size_allocate_no_center at /workspace/srcdir/gtk/build-gtk/../gtk/gtkbox.c:817
gtk_box_allocate_contents at /workspace/srcdir/gtk/build-gtk/../gtk/gtkbox.c:1211
gtk_css_gadget_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkcssgadget.c:790
gtk_box_size_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkbox.c:1225
g_closure_invoke at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
signal_emit_unlocked_R at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gtk_widget_size_allocate_with_baseline at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwidget.c:6177
gtk_window_size_allocate at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwindow.c:7922
g_closure_invoke at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
signal_emit_unlocked_R at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gtk_widget_size_allocate_with_baseline at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwidget.c:6177
gtk_window_move_resize at /workspace/srcdir/gtk/build-gtk/../gtk/gtkwindow.c:10017
_g_closure_invoke_va at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gtk_container_idle_sizer at /workspace/srcdir/gtk/build-gtk/../gtk/gtkcontainer.c:2066
_g_closure_invoke_va at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit_valist at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
g_signal_emit at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libgobject-2.0.so.0 (unknown line)
gdk_frame_clock_paint_idle at /workspace/srcdir/gtk/build-gtk/../gdk/gdkframeclockidle.c:575
gdk_threads_dispatch at /workspace/srcdir/gtk/build-gtk/../gdk/gdk.c:769
g_timeout_dispatch at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libglib-2.0.so.0 (unknown line)
g_main_context_dispatch at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libglib-2.0.so.0 (unknown line)
g_main_context_iterate.isra.26 at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libglib-2.0.so.0 (unknown line)
g_main_loop_run at /nix/store/1irbmzh6c64ilawa18cwc69r394s0wjj-Glib/lib/libglib-2.0.so.0 (unknown line)
gtk_main at /workspace/srcdir/gtk/build-gtk/../gtk/gtkmain.c:1329
#253 at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/events.jl:2
unknown function (ip: 0x7fab301351ff)
g_sigatom at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/GLib/signals.jl:176
jfptr_g_sigatom_3934 at /tmp/compiled/v1.9/GtkObservables/AbPKf_UxsZQ.so (unknown line)
gtk_main at /nix/store/yq6430hsbz8pwdwcqq66x2bxjm22qh10-julia-depot/depot/packages/Gtk/oo3cW/src/events.jl:1
jfptr_gtk_main_2141 at /tmp/compiled/v1.9/Gtk/Vjnq0_UxsZQ.so (unknown line)
jl_apply at /build/julia-1.9.1/src/julia.h:1879 [inlined]
start_task at /build/julia-1.9.1/src/task.c:1092
Allocations: 22469597 (Pool: 22463232; Big: 6365); GC: 37
Segmentation fault (core dumped)
```
The problem seems to be that it doesn't find fonts. One way to fix this is to define the env. var `FONTCONFIG_FILE`.

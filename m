From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Sat, 24 Dec 2022 19:54:15 +0000
Message-ID: <207611.c1364577352@nixpkgs.nixlore.dev>
In-Reply-To: <207611@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#issuecomment-1364577352
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that this works well in conclusion with #200971.

By applying

```nix
preCheck = ''
  export NIX_DEBUG_INFO_DIRS=${glib.debug}/lib/debug:${gtk4.debug}/lib/debug
  export LD_PRELOAD=${libsegfault}/lib/libsegfault.so
  export SEGFAULT_SIGNALS=all
'';
```

I got

```
 0# (anonymous namespace)::segabort_handler(int) in /nix/store/qj2d2j1sl9qgfdj0yxdvwlxcq7l2sa2n-libsegfault-unstable-2022-11-13/lib/libsegfault.so
 1# 0x00007FFFF6E3DBF0 in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
 2# g_log_writer_default at ../glib/gmessages.c:2844
 3# g_log_structured_array at ../glib/gmessages.c:1967
 4# g_log_structured_standard at ../glib/gmessages.c:2053
 5# get_bus_address_dbus.constprop.0 at ../gtk/a11y/gtkatspicontext.c:1635
 6# get_bus_address.part.0 at ../gtk/a11y/gtkatspicontext.c:1715
 7# gtk_at_spi_create_context at ../gtk/a11y/gtkatspicontext.c:1760
 8# gtk_at_context_create at ../gtk/gtkatcontext.c:569
 9# gtk_widget_accessible_get_at_context at ../gtk/gtkwidget.c:8437
10# gtk_widget_init at ../gtk/gtkwidget.c:2368
11# g_type_create_instance at ../gobject/gtype.c:1917
12# g_object_new_internal at ../gobject/gobject.c:2228
13# g_object_new_valist at ../gobject/gobject.c:2567
14# g_object_new at ../gobject/gobject.c:2044
15# test_marker_layer_new in /build/source/build/tests/marker-layer
16# g_test_run_suite_internal at ../glib/gtestutils.c:3021
17# g_test_run_suite_internal at ../glib/gtestutils.c:3041
18# g_test_run_suite at ../glib/gtestutils.c:3115
19# g_test_run at ../glib/gtestutils.c:2234
20# main in /build/source/build/tests/marker-layer
21# __libc_start_call_main in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
22# __libc_start_main_impl in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
23# _start in /build/source/build/tests/marker-layer
```

compared to the following (without this patch set):

```
 0# (anonymous namespace)::segabort_handler(int) in /nix/store/qj2d2j1sl9qgfdj0yxdvwlxcq7l2sa2n-libsegfault-unstable-2022-11-13/lib/libsegfault.so
 1# 0x00007FFFF6E3DBF0 in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
 2# g_log_writer_default in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
 3# g_log_structured_array in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
 4# g_log_structured_standard in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
 5# get_bus_address_dbus.constprop.0 in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
 6# get_bus_address.part.0 in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
 7# gtk_at_spi_create_context in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
 8# gtk_at_context_create in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
 9# gtk_widget_accessible_get_at_context in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
10# gtk_widget_init in /nix/store/nxb37gpb5rikxrppjd72rc1d3x91w13l-gtk4-4.8.3/lib/libgtk-4.so.1
11# g_type_create_instance in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libgobject-2.0.so.0
12# g_object_new_internal in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libgobject-2.0.so.0
13# g_object_new_with_properties in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libgobject-2.0.so.0
14# g_object_new in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libgobject-2.0.so.0
15# test_map_add_layers in /build/source/build/tests/map
16# g_test_run_suite_internal in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
17# g_test_run_suite_internal in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
18# g_test_run_suite in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
19# g_test_run in /nix/store/61qy7d70070djqcg135l22v18a5py758-glib-2.74.3/lib/libglib-2.0.so.0
20# main in /build/source/build/tests/map
21# __libc_start_call_main in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
22# __libc_start_main_impl in /nix/store/ayfr5l52xkqqjn3n4h9jfacgnchz1z7s-glibc-2.35-224/lib/libc.so.6
23# _start in /build/source/build/tests/map
```

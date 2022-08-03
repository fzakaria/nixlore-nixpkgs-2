From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zrythm: crashes on startup
Date: Wed, 03 Aug 2022 00:10:26 +0000
Message-ID: <184839.c1203338117@nixpkgs.nixlore.dev>
In-Reply-To: <184839@nixpkgs.nixlore.dev>
References: <184839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184839#issuecomment-1203338117
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some details when I run it on my 22.05 system.

Output:
```console
zrythm-Message: 02:07:52.973: (load_icon:777): Attempting to load an icon from the icon theme...
zrythm-Message: 02:07:52.984: (load_icon:782): found: 1
zrythm-Message: 02:07:52.984: (load_icon:813): Icon found.
zrythm-Message: 02:07:52.984: (load_icon:777): Attempting to load an icon from the icon theme...
zrythm-Message: 02:07:52.984: (load_icon:782): found: 0

(zrythm:185815): zrythm-WARNING **: 02:07:52.984: (load_icon:787): icon 'node-type-cusp' not found, falling back to zrythm-dark
zrythm-Message: 02:07:52.985: (load_icon:796): found: 0

(zrythm:185815): zrythm-CRITICAL **: 02:07:52.985: (load_icon:806): Failed to load icon from icon theme. Please install zrythm and breeze-icons.
Failed to load icon from icon theme. Please install zrythm and breeze-icons.
Gtk-Message: 02:07:53.478: (gtk_dialog_map:636): GtkDialog mapped without a transient parent. This is discouraged.

(zrythm:185815): zrythm-ERROR **: 02:07:53.480: (load_icon:811): Failed to load icon
Trace/breakpoint trap (core dumped)
```
gdb:
```console
Thread 1 ".zrythm-wrapped" received signal SIGTRAP, Trace/breakpoint trap.
0x0000000000513cbe in _log_abort (breakpoint=1) at ../src/utils/log.c:164
164	../src/utils/log.c: No such file or directory.
(gdb) bt
#0  0x0000000000513cbe in _log_abort (breakpoint=1) at ../src/utils/log.c:164
#1  log_writer_default_custom (user_data=<optimized out>, n_fields=<optimized out>, fields=0x7fffffffa330, log_level=<optimized out>)
    at ../src/utils/log.c:929
#2  log_writer (log_level=<optimized out>, fields=0x7fffffffa330, n_fields=<optimized out>, self=<optimized out>)
    at ../src/utils/log.c:1041
#3  0x00007ffff7145163 in g_log_structured_array () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libglib-2.0.so.0
#4  0x00007ffff7145cb2 in g_log_structured_standard () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libglib-2.0.so.0
#5  0x0000000000470132 in load_icon (default_settings=0x2bbd50c0, icon_theme=0x2bbe2030, icon_name=0x5c20c7 "node-type-cusp")
    at ../src/zrythm_app.c:811
#6  0x0000000000471cc8 in zrythm_app_startup (app=<optimized out>) at ../src/zrythm_app.c:1240
#7  0x00007ffff7239849 in _g_closure_invoke_va () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgobject-2.0.so.0
#8  0x00007ffff7252153 in g_signal_emit_valist () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgobject-2.0.so.0
#9  0x00007ffff725241f in g_signal_emit () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgobject-2.0.so.0
#10 0x00007ffff7363f92 in g_application_register () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgio-2.0.so.0
#11 0x00007ffff736436a in g_application_real_local_command_line ()
   from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgio-2.0.so.0
#12 0x00007ffff73646ae in g_application_run () from /nix/store/4jv1hgn10vlqlq5scpd4fk47xdgjqz9m-glib-2.72.3/lib/libgio-2.0.so.0
#13 0x000000000046472c in main (argc=1, argv=0x7fffffffb0f8) at ../src/main.c:42
```

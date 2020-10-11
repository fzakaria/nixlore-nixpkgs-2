From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Sun, 11 Oct 2020 08:27:30 +0000
Message-ID: <100030.c706669746@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706669746
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a log where the issue don't happened: https://gist.github.com/davidak/390947ae15caa37b4194cd3d4f9c1de0

The libGL error is still there, so that does not cause any visible issue.

https://gist.github.com/davidak/390947ae15caa37b4194cd3d4f9c1de0#file-gistfile1-txt-L1652-L1669

>Any coredumps?

yes
```
[davidak@gaming:~]$ coredumpctl list
TIME                            PID   UID   GID SIG COREFILE  EXE
...
Wed 2020-10-07 15:38:51 CEST   2493  1000   100  11 missing   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Wed 2020-10-07 15:39:24 CEST   2557  1000   100  11 missing   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Wed 2020-10-07 15:39:27 CEST   2570  1000   100  11 missing   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Wed 2020-10-07 15:51:57 CEST   5257  1000   100   5 missing   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Thu 2020-10-08 12:36:08 CEST   6584  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Fri 2020-10-09 21:29:21 CEST   7883  1000   100  11 present   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Fri 2020-10-09 21:29:21 CEST   7708  1000   100  11 present   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Fri 2020-10-09 21:29:21 CEST   7748  1000   100  11 present   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Fri 2020-10-09 21:29:21 CEST   7679  1000   100  11 present   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Fri 2020-10-09 21:29:22 CEST   7818  1000   100  11 present   /nix/store/n7f1khvp1dbi58rwsa2mk8ycghx9lpjh-elementary-photos-2.7.0/bin/.io.elementary.photos-wrapped
Sun 2020-10-11 05:24:15 CEST   6582  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 05:58:29 CEST   3128  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:04:52 CEST   2861  1000   100  11 present   /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped
Sun 2020-10-11 06:06:37 CEST   3008  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:17:10 CEST   2477  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:31:58 CEST   2389  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:43:00 CEST   6460  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:55:34 CEST   4085  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 06:58:14 CEST   2074  1000   100  11 present   /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped
Sun 2020-10-11 07:05:23 CEST   6104  1000   100   5 present   /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
Sun 2020-10-11 07:22:23 CEST   1907  1000   100  11 present   /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped
Sun 2020-10-11 07:26:46 CEST   6117  1000   100   6 truncated /nix/store/k9mqsv6j7wryxhac724n7vbcmdjddvh8-obs-studio-25.0.8/bin/..obs-wrapped-wrapped
```
```
[davidak@gaming:~]$ coredumpctl info 1907
           PID: 1907 (.gala-wrapped)
           UID: 1000 (davidak)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sun 2020-10-11 07:22:22 CEST (3h 0min ago)
  Command Line: /run/current-system/sw/bin/gala
    Executable: /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (davidak)
       Boot ID: 2d8fd49bf60a4d92b677ae14ed1e6d3c
    Machine ID: 7adea793c51646eb9781f0a4f62322d6
      Hostname: gaming
       Storage: /var/lib/systemd/coredump/core.\x2egala-wrapped.1000.2d8fd49bf60a4d92b677ae14ed1e6d3c.1907.1602393742000000.lz4
       Message: Process 1907 (.gala-wrapped) of user 1000 dumped core.
```
```
[davidak@gaming:~]$ coredumpctl gdb 1907
...
GNU gdb (GDB) 9.2
Copyright (C) 2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped...
(No debugging symbols found in /nix/store/lsipgfkb8cd0yy99vj7fyh4g2b8fnc05-gala-3.3.2/bin/.gala-wrapped)
[New LWP 1907]
[New LWP 1913]
[New LWP 1940]
[New LWP 1937]
[New LWP 1915]
[New LWP 1931]
[New LWP 1956]
[New LWP 1939]
[New LWP 1934]
[New LWP 1938]
[New LWP 1916]
[New LWP 1945]
[New LWP 1949]
[New LWP 1946]
[New LWP 1936]
[New LWP 1941]
[New LWP 1943]
[New LWP 1933]
[New LWP 1942]
[New LWP 1951]
[New LWP 1944]
[New LWP 1990]
[New LWP 1988]
[New LWP 1932]
[New LWP 1947]
[New LWP 1935]
[New LWP 1948]
[New LWP 1950]
[New LWP 1952]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libthread_db.so.1".
Core was generated by `/run/current-system/sw/bin/gala'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007f5277fd85dd in free () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
--Type <RET> for more, q to quit, c to continue without paging--
[Current thread is 1 (Thread 0x7f5276d4efc0 (LWP 1907))]
(gdb) bt
#0  0x00007f5277fd85dd in free () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#1  0x00007f52795343f5 in g_bytes_unref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#2  0x00007f527959af7b in g_variant_unref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#3  0x00007f527959b031 in g_variant_release_children () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#4  0x00007f527959afd0 in g_variant_unref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#5  0x00007f52793e3a80 in g_dbus_message_finalize () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgio-2.0.so.0
#6  0x00007f52794c3f4e in g_object_unref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#7  0x00007f52793dae3d in signal_instance_free () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgio-2.0.so.0
#8  0x00007f52795587a3 in g_source_callback_unref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#9  0x00007f52795590c9 in g_source_destroy_internal () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#10 0x00007f527955c3a8 in g_main_context_dispatch () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#11 0x00007f527955c6d0 in g_main_context_iterate.isra () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#12 0x00007f527955c9a3 in g_main_loop_run () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#13 0x00007f527860d014 in meta_run () from /nix/store/2jdkd4396gycbiql803n471dgx8gxvk3-mutter-3.34.5/lib/libmutter-5.so.0
#14 0x00000000004259e0 in gala_main ()
#15 0x00007f5277f76c7d in __libc_start_main () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#16 0x000000000041c16a in _start ()
```
Is that helpful?

**Update**: Had it again. It's actually the `io.elementary.wingpanel.applications-menu/switchboard-plugin` dump.
```
[davidak@gaming:~]$ coredumpctl gdb 3140
           PID: 3140 (switchboard-plu)
           UID: 1000 (davidak)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Sun 2020-10-11 10:35:20 CEST (48s ago)
  Command Line: /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin --dbus-address=unix:abstract=/tmp/applications-menu-2900
    Executable: /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin
 Control Group: /user.slice/user-1000.slice/session-4.scope
          Unit: session-4.scope
         Slice: user-1000.slice
       Session: 4
     Owner UID: 1000 (davidak)
       Boot ID: e2b6af2111834e0e86ac263d35b28a2b
    Machine ID: 7adea793c51646eb9781f0a4f62322d6
      Hostname: gaming
       Storage: /var/lib/systemd/coredump/core.switchboard-plu.1000.e2b6af2111834e0e86ac263d35b28a2b.3140.1602405320000000.lz4
       Message: Process 3140 (switchboard-plu) of user 1000 dumped core.

GNU gdb (GDB) 9.2
...
Reading symbols from /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin...
(No debugging symbols found in /nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/lib/io.elementary.wingpanel.applications-menu/switchboard-plugin)

warning: core file may not match specified executable file.
[New LWP 3140]
[New LWP 3143]
[New LWP 3141]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libthread_db.so.1".
Core was generated by `/nix/store/sjw2j6aigqrnr0kmsybwyp5ia73v1fsv-wingpanel-applications-menu-2.7.1/l'.
Program terminated with signal SIGTRAP, Trace/breakpoint trap.
#0  0x00007f68fe0983f5 in _g_log_abort () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
[Current thread is 1 (Thread 0x7f68fd9a1840 (LWP 3140))]
(gdb) bt
#0  0x00007f68fe0983f5 in _g_log_abort () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#1  0x00007f68fe099465 in g_log_default_handler () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#2  0x00007f68fe0996ac in g_logv () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#3  0x00007f68fe09988f in g_log () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libglib-2.0.so.0
#4  0x00007f68fdf024d4 in g_settings_set_property () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgio-2.0.so.0
#5  0x00007f68fdffa8a1 in g_object_new_internal () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#6  0x00007f68fdffc234 in g_object_new_valist () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#7  0x00007f68fdffc7b9 in g_object_new () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#8  0x00007f68e315725c in pantheon_keyboard_plug_class_init () from /nix/store/ykmpq78p2cpdmbb140gs1z10wy7qblb9-switchboard-2.4.0-with-plugs/lib/switchboard/hardware/libkeyboard.so
#9  0x00007f68fe018a01 in g_type_class_ref () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#10 0x00007f68fdffc6c6 in g_object_new_valist () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#11 0x00007f68fdffc7b9 in g_object_new () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#12 0x00007f68e3158064 in pantheon_keyboard_plug_construct () from /nix/store/ykmpq78p2cpdmbb140gs1z10wy7qblb9-switchboard-2.4.0-with-plugs/lib/switchboard/hardware/libkeyboard.so
#13 0x00007f68fde0d917 in switchboard_plugs_manager_find_plugins () from /nix/store/677q7vvb2ijrigamhgmgi6q25lacdisx-switchboard-2.4.0/lib/libswitchboard-2.0.so.0
#14 0x00007f68fde0d823 in switchboard_plugs_manager_find_plugins () from /nix/store/677q7vvb2ijrigamhgmgi6q25lacdisx-switchboard-2.4.0/lib/libswitchboard-2.0.so.0
#15 0x00007f68fde0dcc8 in switchboard_plugs_manager_get_default () from /nix/store/677q7vvb2ijrigamhgmgi6q25lacdisx-switchboard-2.4.0/lib/libswitchboard-2.0.so.0
#16 0x0000000000404033 in switchboard_plugin_load_plugs_co ()
#17 0x0000000000404c62 in switchboard_plugin_constructor ()
#18 0x00007f68fdffadb5 in g_object_new_internal () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#19 0x00007f68fdffbdbd in g_object_new_with_properties () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#20 0x00007f68fdffc7e1 in g_object_new () from /nix/store/20xzw51lk1amp13p7li35a5jdrjj8qp0-glib-2.64.5/lib/libgobject-2.0.so.0
#21 0x0000000000404e22 in _vala_main ()
#22 0x00007f68fdb99c7d in __libc_start_main () from /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6
#23 0x000000000040351a in _start ()
```

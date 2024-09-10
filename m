From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape crashes when I save or open a file
Date: Tue, 10 Sep 2024 06:58:36 +0000
Message-ID: <249616.c2339825147@nixpkgs.nixlore.dev>
In-Reply-To: <249616@nixpkgs.nixlore.dev>
References: <249616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-2339825147
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see anything indicating it is related. Especially if enabling dconf module does not help here.

From the cleaned up trace [gathered above](https://github.com/NixOS/nixpkgs/issues/249616#issuecomment-1913760055)

Trace
```gdb
rm tmux-bash.log NIX_DEBUG_INFO_DIRS=$(nix-build '<nixpkgs>' --no-out-link -A gtk3.debug)/lib/debug:$(nix-build '<nixpkgs>' --no-out-link -A glib.debug)/lib/debug coredumpctl gdb

           PID: 3023674 (.inkscape-wrapp)
           UID: 1000 (sig)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2024-01-29 08:12:15 PST (1min 29s ago)
  Command Line: /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/inkscape
    Executable: /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/.inkscape-wrapped
 Control Group: /user.slice/user-1000.slice/session-1.scope
          Unit: session-1.scope
         Slice: user-1000.slice
       Session: 1
     Owner UID: 1000 (sig)
       Boot ID: 58d800f26ce44d7c9423b62388d008cc
    Machine ID: 24d3b903e50546e2ad15f9d118409fca
      Hostname: desktop3
       Storage: /var/lib/systemd/coredump/core.\x2einkscape-wrapp.1000.58d800f26ce44d7c9423b62388d008cc.3023674.1706544735000000.zst (present)
  Size on Disk: 7.3M
       Message: Process 3023674 (.inkscape-wrapp) of user 1000 dumped core.
                
                Module libdconfsettings.so without build-id.
                Module librsvg-2.so.2 without build-id.
                Module libpixbufloader-svg.so without build-id.
                Module libcap.so.2 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libdbus-1.so.3 without build-id.
                Module libatspi.so.0 without build-id.
                Module libplds4.so without build-id.
                Module libnssutil3.so without build-id.
                Module libdeflate.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libssh2.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libpcre.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libunistring.so.5 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libaspell.so.15 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtracker-sparql-3.0.so.0 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libicui18n.so.73 without build-id.
                Module libicudata.so.73 without build-id.
                Module libicuuc.so.73 without build-id.
                Module libwpd-0.10.so.10 without build-id.
                Module libnspr4.so without build-id.
                Module libplc4.so without build-id.
                Module libnss3.so without build-id.
                Module libsmime3.so without build-id.
                Module libtiff.so.6 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module lib2geom.so.1.3.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libxml2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libenchant-2.so.2 without build-id.
                Module libgspell-1.so.2 without build-id.
                Module libz.so.1 without build-id.
                Module libatk-1.0.so.0 without build-id.
                Module libsigc-2.0.so.0 without build-id.
                Module libcairomm-1.0.so.1 without build-id.
                Module libglibmm-2.4.so.1 without build-id.
                Module libpangomm-1.4.so.1 without build-id.
                Module libgiomm-2.4.so.1 without build-id.
                Module libgdkmm-3.0.so.1 without build-id.
                Module libatkmm-1.6.so.1 without build-id.
                Module libgtkmm-3.0.so.1 without build-id.
                Module libpotrace.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libcdr-0.1.so.1 without build-id.
                Module libvisio-0.1.so.1 without build-id.
                Module librevenge-stream-0.0.so.0 without build-id.
                Module librevenge-0.0.so.0 without build-id.
                Module libwpg-0.3.so.3 without build-id.
                Module libpoppler-glib.so.8 without build-id.
                Module libpoppler.so.133 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libgslcblas.so.0 without build-id.
                Module libgsl.so.27 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libboost_atomic.so.1.81.0 without build-id.
                Module libboost_filesystem.so.1.81.0 without build-id.
                Module libinkscape_base.so.1.3.2.0 without build-id.
                Module .inkscape-wrapped without build-id.
                Stack trace of thread 3023674:
                #0  0x00007f2e945550d9 gtk_widget_get_visible (libgtk-3.so.0 + 0x3550d9)
                #1  0x00007f2e9439454c gtk_file_chooser_widget_get_default_size (libgtk-3.so.0 + 0x19454c)
                #2  0x00007f2e9438e907 file_chooser_widget_default_size_changed (libgtk-3.so.0 + 0x18e907)
                #3  0x00007f2e962ee4f0 g_closure_invoke (libgobject-2.0.so.0 + 0x174f0)
                #4  0x00007f2e963014ad signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2a4ad)
                #5  0x00007f2e96302b8c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bb8c)
                #6  0x00007f2e96308aea g_signal_emit_by_name (libgobject-2.0.so.0 + 0x31aea)
                #7  0x00007f2e962f1871 g_cclosure_marshal_VOID__OBJECTv (libgobject-2.0.so.0 + 0x1a871)
                #8  0x00007f2e962ee6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #9  0x00007f2e96302d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                #10 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #11 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #12 0x00007f2e9455328c gtk_widget_propagate_hierarchy_changed_recurse (libgtk-3.so.0 + 0x35328c)
                #13 0x00007f2e942d8f10 gtk_box_forall (libgtk-3.so.0 + 0xd8f10)
                #14 0x00007f2e945532bf gtk_widget_propagate_hierarchy_changed_recurse (libgtk-3.so.0 + 0x3532bf)
                #15 0x00007f2e94556444 _gtk_widget_propagate_hierarchy_changed (libgtk-3.so.0 + 0x356444)
                #16 0x00007f2e94564022 gtk_widget_unparent (libgtk-3.so.0 + 0x364022)
                #17 0x00007f2e942d42a9 gtk_bin_remove (libgtk-3.so.0 + 0xd42a9)
                #18 0x00007f2e9516da65 _ZN3Gtk15Container_Class22remove_callback_normalEP13_GtkContainerP10_GtkWidget (libgtkmm-3.0.so.1 + 0x36da65)
                #19 0x00007f2e962f1871 g_cclosure_marshal_VOID__OBJECTv (libgobject-2.0.so.0 + 0x1a871)
                #20 0x00007f2e962ee6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #21 0x00007f2e96302d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                #22 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #23 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #24 0x00007f2e94325585 gtk_container_remove (libgtk-3.so.0 + 0x125585)
                #25 0x00007f2e9455b164 gtk_widget_dispose (libgtk-3.so.0 + 0x35b164)
                #26 0x00007f2e962f4f88 g_object_run_dispose (libgobject-2.0.so.0 + 0x1df88)
                #27 0x00007f2e94567d89 gtk_window_forall (libgtk-3.so.0 + 0x367d89)
                #28 0x00007f2e9516cf77 _ZN3Gtk15Container_Class21forall_vfunc_callbackEP13_GtkContaineriPFvP10_GtkWidgetPvES5_ (libgtkmm-3.0.so.1 + 0x36cf77)
                #29 0x00007f2e94327268 gtk_container_destroy (libgtk-3.so.0 + 0x127268)
                #30 0x00007f2e962ee4f0 g_closure_invoke (libgobject-2.0.so.0 + 0x174f0)
                #31 0x00007f2e96300fca signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x29fca)
                #32 0x00007f2e96302b8c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bb8c)
                #33 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #34 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #35 0x00007f2e9455b240 gtk_widget_dispose (libgtk-3.so.0 + 0x35b240)
                #36 0x00007f2e9456ee18 gtk_window_dispose (libgtk-3.so.0 + 0x36ee18)
                #37 0x00007f2e962f4f88 g_object_run_dispose (libgobject-2.0.so.0 + 0x1df88)
                #38 0x00007f2e9521b6d5 _ZN3Gtk6Window19_release_c_instanceEv (libgtkmm-3.0.so.1 + 0x41b6d5)
                #39 0x00007f2e95180917 _ZN3Gtk17FileChooserDialogD2Ev (libgtkmm-3.0.so.1 + 0x380917)
                #40 0x00007f2e9792a2d1 _ZN8Inkscape2UI6Dialog21FileOpenDialogImplGtkD0Ev (libinkscape_base.so.1.3.2.0 + 0x112a2d1)
                #41 0x00007f2e97a7de1e _ZN8Inkscape2UI6Dialog11StartScreen13load_documentEv (libinkscape_base.so.1.3.2.0 + 0x127de1e)
                #42 0x00007f2e94dd6d2e _ZN4Glib17SignalProxyNormal19slot0_void_callbackEP8_GObjectPv (libglibmm-2.4.so.1 + 0x6ad2e)
                #43 0x00007f2e962ee4f0 g_closure_invoke (libgobject-2.0.so.0 + 0x174f0)
                #44 0x00007f2e9630184f signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2a84f)
                #45 0x00007f2e96302b8c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bb8c)
                #46 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #47 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #48 0x00007f2e942e84b0 gtk_real_button_released (libgtk-3.so.0 + 0xe84b0)
                #49 0x00007f2e951512de _ZN3Gtk12Button_Class17released_callbackEP10_GtkButton (libgtkmm-3.0.so.1 + 0x3512de)
                #50 0x00007f2e962ee6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #51 0x00007f2e96302d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                #52 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #53 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #54 0x00007f2e942e6800 multipress_released_cb (libgtk-3.so.0 + 0xe6800)
                #55 0x00007f2e942a4829 _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv (libgtk-3.so.0 + 0xa4829)
                #56 0x00007f2e962ee6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #57 0x00007f2e96302d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                #58 0x00007f2e96308832 g_signal_emit_valist (libgobject-2.0.so.0 + 0x31832)
                #59 0x00007f2e963088df g_signal_emit (libgobject-2.0.so.0 + 0x318df)
                #60 0x00007f2e943bc736 gtk_gesture_multi_press_end (libgtk-3.so.0 + 0x1bc736)
                #61 0x00007f2e962f15c2 g_cclosure_marshal_VOID__BOXEDv (libgobject-2.0.so.0 + 0x1a5c2)
                #62 0x00007f2e962ee6e9 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x176e9)
                #63 0x00007f2e96302d14 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2bd14)
                
                Stack trace of thread 3023752:
                #0  0x00007f2e93917d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007f2e95d25f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007f2e95d265cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                #3  0x00007f2e8cd2889d dconf_gdbus_worker_thread (libdconfsettings.so + 0xb89d)
                #4  0x00007f2e95d52ccd g_thread_proxy (libglib-2.0.so.0 + 0x8accd)
                #5  0x00007f2e938a3084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007f2e9392560c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3023676:
                #0  0x00007f2e93917d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007f2e95d25f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007f2e95d265cc g_main_context_iteration (libglib-2.0.so.0 + 0x5e5cc)
                #3  0x00007f2e95d26611 glib_worker_main (libglib-2.0.so.0 + 0x5e611)
                #4  0x00007f2e95d52ccd g_thread_proxy (libglib-2.0.so.0 + 0x8accd)
                #5  0x00007f2e938a3084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007f2e9392560c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3023675:
                #0  0x00007f2e9392363d syscall (libc.so.6 + 0x10b63d)
                #1  0x00007f2e95d804c0 g_cond_wait (libglib-2.0.so.0 + 0xb84c0)
                #2  0x00007f2e95cf014b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2814b)
                #3  0x00007f2e95d53312 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x8b312)
                #4  0x00007f2e95d52ccd g_thread_proxy (libglib-2.0.so.0 + 0x8accd)
                #5  0x00007f2e938a3084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007f2e9392560c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3023677:
                #0  0x00007f2e93917d8f __poll (libc.so.6 + 0xffd8f)
                #1  0x00007f2e95d25f97 g_main_context_iterate_unlocked.constprop.0 (libglib-2.0.so.0 + 0x5df97)
                #2  0x00007f2e95d267ef g_main_loop_run (libglib-2.0.so.0 + 0x5e7ef)
                #3  0x00007f2e95f36586 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x125586)
                #4  0x00007f2e95d52ccd g_thread_proxy (libglib-2.0.so.0 + 0x8accd)
                #5  0x00007f2e938a3084 start_thread (libc.so.6 + 0x8b084)
                #6  0x00007f2e9392560c __clone3 (libc.so.6 + 0x10d60c)
                
                Stack trace of thread 3023832:
                #0  0x00007f2e9392363d syscall (libc.so.6 + 0x10b63d)
                #1  0x00007f2e95d8066c g_cond_wait_until (libglib-2.0.so.0 + 0xb866c)
                #2  0x00007f2e95cf0121 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x28121)
                #3  0x00007f2e95cf0711 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x28711)
                #4  0x00007f2e95d534cd g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8b4cd)
                #5  0x00007f2e95d52ccd g_thread_proxy (libglib-2.0.so.0 + 0x8accd)
                #6  0x00007f2e938a3084 start_thread (libc.so.6 + 0x8b084)
                #7  0x00007f2e9392560c __clone3 (libc.so.6 + 0x10d60c)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 13.2
Copyright (C) 2023 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/.inkscape-wrapped...
(No debugging symbols found in /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/.inkscape-wrapped)

warning: Can't open file /SYSV00000000 (deleted) during file-backed mapping note processing

warning: core file may not match specified executable file.
[New LWP 3023674]
[New LWP 3023752]
[New LWP 3023676]
[New LWP 3023675]
[New LWP 3023677]
[New LWP 3023832]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libthread_db.so.1".
Core was generated by `/nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/inkscape'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007f2e945550d9 in gtk_widget_get_visible (widget=0x2055440) at ../gtk/gtkwidget.c:9126
9126	../gtk/gtkwidget.c: No such file or directory.
[Current thread is 1 (Thread 0x7f2e9027dbc0 (LWP 3023674))]
warning: File "/nix/store/giyri337jb6sa1qyff6qp771qfq10yhf-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/myw67gkgayf3s2mniij7zwd79lxy8v0k-gcc-12.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/giyri337jb6sa1qyff6qp771qfq10yhf-gcc-12.3.0-lib/lib/libstdc++.so.6.0.30-gdb.py
line to your configuration file "/home/sig/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/sig/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
(gdb) bt

#0  0x00007f2e945550d9 in gtk_widget_get_visible (widget=0x2055440) at ../gtk/gtkwidget.c:9126
#1  0x00007f2e9439454c in gtk_file_chooser_widget_get_default_size (chooser_embed=0x1eda820, default_width=0x7ffc453e6a40, default_height=0x7ffc453e6a44)
    at ../gtk/gtkfilechooserwidget.c:6435
#2  0x00007f2e9438e907 in file_chooser_widget_default_size_changed (widget=0x1eda820, dialog=0x1e83cf0) at ../gtk/gtkfilechooserdialog.c:377
#3  0x00007f2e962ee4f0 in g_closure_invoke (closure=0x1e2c130, return_value=0x0, n_param_values=n_param_values@entry=1, 
    param_values=param_values@entry=0x7ffc453e6c50, invocation_hint=invocation_hint@entry=0x7ffc453e6ba0) at ../gobject/gclosure.c:832
#4  0x00007f2e963014ad in signal_emit_unlocked_R (node=node@entry=0x7ffc453e6d00, detail=detail@entry=0, instance=instance@entry=0x1eda820, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffc453e6c50) at ../gobject/gsignal.c:3980
#5  0x00007f2e96302b8c in signal_emit_valist_unlocked (instance=instance@entry=0x1eda820, signal_id=signal_id@entry=322, detail=<optimized out>, 
    var_args=var_args@entry=0x7ffc453e6e48) at ../gobject/gsignal.c:3612
#6  0x00007f2e96308aea in g_signal_emit_by_name (instance=0x1eda820, detailed_signal=0x7f2e94643ad3 "default-size-changed") at ../gobject/gsignal.c:3716
#7  0x00007f2e962f1871 in g_cclosure_marshal_VOID__OBJECTv (closure=0x9e2340, return_value=<optimized out>, instance=0x1eda820, args=<optimized out>, 
    marshal_data=<optimized out>, n_params=<optimized out>, param_types=0x9e1ec0) at ../gobject/gmarshal.c:1910
#8  0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x9e2340, return_value=0x0, instance=instance@entry=0x1eda820, 
    args=args@entry=0x7ffc453e7250, n_params=n_params@entry=1, param_types=param_types@entry=0x9e1ec0) at ../gobject/gclosure.c:895
#9  0x00007f2e96302d14 in signal_emit_valist_unlocked (instance=instance@entry=0x1eda820, signal_id=signal_id@entry=120, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e7250) at ../gobject/gsignal.c:3516
#10 0x00007f2e96308832 in g_signal_emit_valist (instance=0x1eda820, signal_id=120, detail=0, var_args=0x7ffc453e7250) at ../gobject/gsignal.c:3355
#11 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x1eda820, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#12 0x00007f2e94550d3e in do_screen_change (widget=widget@entry=0x1eda820, old_screen=<optimized out>, new_screen=<optimized out>) at ../gtk/gtkwidget.c:9969
#13 0x00007f2e9455328c in gtk_widget_propagate_hierarchy_changed_recurse (widget=0x1eda820, client_data=0x7ffc453e73c0) at ../gtk/gtkwidget.c:10000
#14 0x00007f2e942d8f10 in gtk_box_forall (container=<optimized out>, include_internals=<optimized out>, 
    callback=0x7f2e945531d0 <gtk_widget_propagate_hierarchy_changed_recurse>, callback_data=0x7ffc453e73c0) at ../gtk/gtkbox.c:2678
#15 0x00007f2e945532bf in gtk_widget_propagate_hierarchy_changed_recurse (widget=0x1e8c1f0, client_data=0x7ffc453e73c0) at ../gtk/gtkwidget.c:10003
#16 0x00007f2e94556444 in _gtk_widget_propagate_hierarchy_changed (widget=widget@entry=0x1e8c1f0, previous_toplevel=previous_toplevel@entry=0x1e83cf0)
    at ../gtk/gtkwidget.c:10041
#17 0x00007f2e94564022 in gtk_widget_unparent (widget=0x1e8c1f0) at ../gtk/gtkwidget.c:4717
#18 0x00007f2e942d42a9 in gtk_bin_remove (container=0x1e83cf0, child=0x1e8c1f0) at ../gtk/gtkbin.c:151
#19 0x00007f2e9516da65 in Gtk::Container_Class::remove_callback_normal(_GtkContainer*, _GtkWidget*) ()
   from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#20 0x00007f2e962f1871 in g_cclosure_marshal_VOID__OBJECTv (closure=0x9e6170, return_value=<optimized out>, instance=0x1e83cf0, args=<optimized out>, 
    marshal_data=<optimized out>, n_params=<optimized out>, param_types=0x9e61a0) at ../gobject/gmarshal.c:1910
#21 0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x9e6170, return_value=0x0, instance=instance@entry=0x1e83cf0, 
    args=args@entry=0x7ffc453e7770, n_params=n_params@entry=1, param_types=param_types@entry=0x9e61a0) at ../gobject/gclosure.c:895
#22 0x00007f2e96302d14 in signal_emit_valist_unlocked (instance=instance@entry=0x1e83cf0, signal_id=signal_id@entry=126, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e7770) at ../gobject/gsignal.c:3516
#23 0x00007f2e96308832 in g_signal_emit_valist (instance=0x1e83cf0, signal_id=126, detail=0, var_args=0x7ffc453e7770) at ../gobject/gsignal.c:3355
#24 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x1e83cf0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#25 0x00007f2e94325585 in gtk_container_remove (container=0x1e83cf0, widget=0x1e8c1f0) at ../gtk/gtkcontainer.c:1907
#26 0x00007f2e9455b164 in gtk_widget_dispose (object=0x1e8c1f0) at ../gtk/gtkwidget.c:12155
#27 0x00007f2e962f4f88 in g_object_run_dispose (object=0x1e8c1f0) at ../gobject/gobject.c:1447
#28 0x00007f2e94567d89 in gtk_window_forall (container=0x1e83cf0, include_internals=0, callback=0x7f2e94552930 <gtk_widget_destroy>, callback_data=0x0)
    at ../gtk/gtkwindow.c:8632
#29 0x00007f2e9516cf77 in Gtk::Container_Class::forall_vfunc_callback(_GtkContainer*, int, void (*)(_GtkWidget*, void*), void*) ()
   from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#30 0x00007f2e94327268 in gtk_container_destroy (widget=0x1e83cf0) at ../gtk/gtkcontainer.c:1702
#31 0x00007f2e962ee4f0 in g_closure_invoke (closure=closure@entry=0x98e8a0, return_value=return_value@entry=0x0, n_param_values=n_param_values@entry=1, 
    param_values=param_values@entry=0x7ffc453e7b00, invocation_hint=invocation_hint@entry=0x7ffc453e7a50) at ../gobject/gclosure.c:832
#32 0x00007f2e96300fca in signal_emit_unlocked_R (node=node@entry=0x7ffc453e7bb0, detail=detail@entry=0, instance=instance@entry=0x1e83cf0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffc453e7b00) at ../gobject/gsignal.c:4100
#33 0x00007f2e96302b8c in signal_emit_valist_unlocked (instance=instance@entry=0x1e83cf0, signal_id=signal_id@entry=53, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e7d10) at ../gobject/gsignal.c:3612
#34 0x00007f2e96308832 in g_signal_emit_valist (instance=0x1e83cf0, signal_id=53, detail=0, var_args=0x7ffc453e7d10) at ../gobject/gsignal.c:3355
#35 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x1e83cf0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#36 0x00007f2e9455b240 in gtk_widget_dispose (object=0x1e83cf0) at ../gtk/gtkwidget.c:12166
#37 0x00007f2e9456ee18 in gtk_window_dispose (object=0x1e83cf0) at ../gtk/gtkwindow.c:3191
#38 0x00007f2e962f4f88 in g_object_run_dispose (object=0x1e83cf0) at ../gobject/gobject.c:1447
#39 0x00007f2e9521b6d5 in Gtk::Window::_release_c_instance() () from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#40 0x00007f2e95180917 in Gtk::FileChooserDialog::~FileChooserDialog() () from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#41 0x00007f2e9792a2d1 in Inkscape::UI::Dialog::FileOpenDialogImplGtk::~FileOpenDialogImplGtk() ()
   from /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#42 0x00007f2e97a7de1e in Inkscape::UI::Dialog::StartScreen::load_document() ()
--Type <RET> for more, q to quit, c to continue without paging--

   from /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#43 0x00007f2e94dd6d2e in Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) ()
   from /nix/store/3qpggx9q4v2vfgwd4dqwhvz69bw3f8hs-glibmm-2.66.6/lib/libglibmm-2.4.so.1
#44 0x00007f2e962ee4f0 in g_closure_invoke (closure=0x17b4ee0, return_value=0x0, n_param_values=n_param_values@entry=1, 
    param_values=param_values@entry=0x7ffc453e82d0, invocation_hint=invocation_hint@entry=0x7ffc453e8220) at ../gobject/gclosure.c:832
#45 0x00007f2e9630184f in signal_emit_unlocked_R (node=node@entry=0x7ffc453e8380, detail=detail@entry=0, instance=instance@entry=0x17b1dd0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffc453e82d0) at ../gobject/gsignal.c:4053
#46 0x00007f2e96302b8c in signal_emit_valist_unlocked (instance=instance@entry=0x17b1dd0, signal_id=signal_id@entry=250, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e84e0) at ../gobject/gsignal.c:3612
#47 0x00007f2e96308832 in g_signal_emit_valist (instance=0x17b1dd0, signal_id=250, detail=0, var_args=0x7ffc453e84e0) at ../gobject/gsignal.c:3355
#48 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x17b1dd0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#49 0x00007f2e942e838d in gtk_button_clicked (button=button@entry=0x17b1dd0) at ../gtk/gtkbutton.c:1541
#50 0x00007f2e942e84b0 in gtk_button_do_release (emit_clicked=1, button=0x17b1dd0) at ../gtk/gtkbutton.c:1845
#51 gtk_button_do_release (emit_clicked=1, button=0x17b1dd0) at ../gtk/gtkbutton.c:1832
#52 gtk_real_button_released (button=0x17b1dd0) at ../gtk/gtkbutton.c:1963
#53 0x00007f2e951512de in Gtk::Button_Class::released_callback(_GtkButton*) ()
   from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#54 0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x1700be0, return_value=0x0, instance=instance@entry=0x17b1dd0, 
    args=args@entry=0x7ffc453e88b0, n_params=n_params@entry=0, param_types=param_types@entry=0x0) at ../gobject/gclosure.c:895
#55 0x00007f2e96302d14 in signal_emit_valist_unlocked (instance=instance@entry=0x17b1dd0, signal_id=signal_id@entry=249, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e88b0) at ../gobject/gsignal.c:3516
#56 0x00007f2e96308832 in g_signal_emit_valist (instance=0x17b1dd0, signal_id=249, detail=0, var_args=0x7ffc453e88b0) at ../gobject/gsignal.c:3355
#57 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x17b1dd0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#58 0x00007f2e942e6800 in multipress_released_cb (gesture=0x17b1f90, n_press=<optimized out>, x=<optimized out>, y=<optimized out>, widget=0x17b1dd0)
    at ../gtk/gtkbutton.c:666
#59 0x00007f2e942a4829 in _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv (closure=<optimized out>, return_value=<optimized out>, instance=<optimized out>, 
    args=<optimized out>, marshal_data=<optimized out>, n_params=<optimized out>, param_types=0x9e7410) at gtk/gtkmarshalers.c:4804
#60 0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x17b2330, return_value=0x0, instance=instance@entry=0x17b1f90, 
    args=args@entry=0x7ffc453e8c60, n_params=n_params@entry=3, param_types=param_types@entry=0x9e7410) at ../gobject/gclosure.c:895
#61 0x00007f2e96302d14 in signal_emit_valist_unlocked (instance=instance@entry=0x17b1f90, signal_id=signal_id@entry=260, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e8c60) at ../gobject/gsignal.c:3516
#62 0x00007f2e96308832 in g_signal_emit_valist (instance=0x17b1f90, signal_id=260, detail=0, var_args=0x7ffc453e8c60) at ../gobject/gsignal.c:3355
#63 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x17b1f90, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#64 0x00007f2e943bc736 in gtk_gesture_multi_press_end (gesture=0x17b1f90, sequence=sequence@entry=0x0) at ../gtk/gtkgesturemultipress.c:287
#65 0x00007f2e962f15c2 in g_cclosure_marshal_VOID__BOXEDv (closure=0x1702210, return_value=<optimized out>, instance=0x17b1f90, args=<optimized out>, 
    marshal_data=<optimized out>, n_params=<optimized out>, param_types=0x1702240) at ../gobject/gmarshal.c:1686
#66 0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x1702210, return_value=0x0, instance=instance@entry=0x17b1f90, 
    args=args@entry=0x7ffc453e9070, n_params=n_params@entry=1, param_types=param_types@entry=0x1702240) at ../gobject/gclosure.c:895
#67 0x00007f2e96302d14 in signal_emit_valist_unlocked (instance=instance@entry=0x17b1f90, signal_id=signal_id@entry=255, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e9070) at ../gobject/gsignal.c:3516
#68 0x00007f2e96308832 in g_signal_emit_valist (instance=0x17b1f90, signal_id=255, detail=0, var_args=0x7ffc453e9070) at ../gobject/gsignal.c:3355
#69 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x17b1f90, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#70 0x00007f2e943b9873 in _gtk_gesture_set_recognized (sequence=0x0, recognized=0, gesture=0x17b1f90) at ../gtk/gtkgesture.c:346
#71 _gtk_gesture_check_recognized (gesture=gesture@entry=0x17b1f90, sequence=sequence@entry=0x0) at ../gtk/gtkgesture.c:387
#72 0x00007f2e943bae53 in gtk_gesture_handle_event (controller=0x17b1f90, event=0x1e8f5b0) at ../gtk/gtkgesture.c:784
#73 0x00007f2e943bdf05 in gtk_gesture_single_handle_event (controller=0x17b1f90, event=0x1e8f5b0) at ../gtk/gtkgesturesingle.c:222
#74 0x00007f2e943832b1 in gtk_event_controller_handle_event (controller=0x17b1f90, event=event@entry=0x1e8f5b0) at ../gtk/gtkeventcontroller.c:230
#75 0x00007f2e9454fd7d in _gtk_widget_run_controllers (widget=0x17b1dd0, event=0x1e8f5b0, phase=GTK_PHASE_BUBBLE) at ../gtk/gtkwidget.c:7447
#76 0x00007f2e9520f944 in Gtk::Widget::on_button_release_event(_GdkEventButton*) ()
   from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#77 0x00007f2e952119b4 in Gtk::Widget_Class::button_release_event_callback(_GtkWidget*, _GdkEventButton*) ()
   from /nix/store/xyg64rclkvr4bm4r2fh2hd22rir8g57z-gtkmm-3.24.8/lib/libgtkmm-3.0.so.1
#78 0x00007f2e9429df34 in _gtk_marshal_BOOLEAN__BOXEDv (closure=0x9dacd0, return_value=0x7ffc453e9490, instance=<optimized out>, args=<optimized out>, 
    marshal_data=<optimized out>, n_params=<optimized out>, param_types=0x9dad00) at gtk/gtkmarshalers.c:130
#79 0x00007f2e962ee6e9 in _g_closure_invoke_va (closure=closure@entry=0x9dacd0, return_value=0x7ffc453e9490, instance=instance@entry=0x17b1dd0, 
    args=args@entry=0x7ffc453e9590, n_params=n_params@entry=1, param_types=param_types@entry=0x9dad00) at ../gobject/gclosure.c:895
#80 0x00007f2e963020ca in signal_emit_valist_unlocked (instance=instance@entry=0x17b1dd0, signal_id=signal_id@entry=79, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e9590) at ../gobject/gsignal.c:3516
#81 0x00007f2e96308832 in g_signal_emit_valist (instance=0x17b1dd0, signal_id=79, detail=0, var_args=0x7ffc453e9590) at ../gobject/gsignal.c:3355
#82 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0x17b1dd0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#83 0x00007f2e945517d4 in gtk_widget_event_internal (widget=widget@entry=0x17b1dd0, event=event@entry=0x1e8f5b0) at ../gtk/gtkwidget.c:7812
#84 0x00007f2e94554041 in gtk_widget_event_internal (event=0x1e8f5b0, widget=0x17b1dd0) at ../gtk/gtkwidget.c:7383
--Type <RET> for more, q to quit, c to continue without paging--

#85 0x00007f2e944056ce in propagate_event_up (topmost=<optimized out>, event=<optimized out>, widget=0x17b1dd0) at ../gtk/gtkmain.c:2588
#86 propagate_event (widget=widget@entry=0x17b1dd0, event=event@entry=0x1e8f5b0, captured=captured@entry=0, topmost=topmost@entry=0x0)
    at ../gtk/gtkmain.c:2691
#87 0x00007f2e94406abc in gtk_propagate_event (widget=widget@entry=0x17b1dd0, event=event@entry=0x1e8f5b0) at ../gtk/gtkmain.c:2725
#88 0x00007f2e944071d6 in gtk_main_do_event (event=0x1e8f5b0) at ../gtk/gtkmain.c:1921
#89 gtk_main_do_event (event=<optimized out>) at ../gtk/gtkmain.c:1691
#90 0x00007f2e94c9e715 in _gdk_event_emit (event=event@entry=0x1e8f5b0) at ../gdk/gdkevents.c:73
#91 0x00007f2e94cf6f02 in gdk_event_source_dispatch (source=<optimized out>, callback=<optimized out>, user_data=<optimized out>)
    at ../gdk/x11/gdkeventsource.c:367
#92 0x00007f2e95d230d7 in g_main_dispatch (context=context@entry=0x98bd80) at ../glib/gmain.c:3476
#93 0x00007f2e95d25ff7 in g_main_context_dispatch_unlocked (context=0x98bd80) at ../glib/gmain.c:4284
#94 g_main_context_iterate_unlocked (context=0x98bd80, block=block@entry=1, dispatch=dispatch@entry=1, self=<optimized out>) at ../glib/gmain.c:4349
#95 0x00007f2e95d267ef in g_main_loop_run (loop=0x1d88710) at ../glib/gmain.c:4551
#96 0x00007f2e94367b73 in gtk_dialog_run (dialog=0xeeaee0) at ../gtk/gtkdialog.c:1399
#97 0x00007f2e97e09296 in InkscapeApplication::on_activate() ()
   from /nix/store/sh6p60rkh9bdj1dl3i14l286skj2nzl4-inkscape-1.3.2/bin/../lib/inkscape/libinkscape_base.so.1.3.2.0
#98 0x00007f2e94dd6d2e in Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) ()
   from /nix/store/3qpggx9q4v2vfgwd4dqwhvz69bw3f8hs-glibmm-2.66.6/lib/libglibmm-2.4.so.1
#99 0x00007f2e962ee4f0 in g_closure_invoke (closure=0xa203b0, return_value=0x0, n_param_values=n_param_values@entry=1, 
    param_values=param_values@entry=0x7ffc453e9c80, invocation_hint=invocation_hint@entry=0x7ffc453e9bd0) at ../gobject/gclosure.c:832
#100 0x00007f2e9630184f in signal_emit_unlocked_R (node=node@entry=0x7ffc453e9d30, detail=detail@entry=0, instance=instance@entry=0xa36dc0, 
    emission_return=emission_return@entry=0x0, instance_and_params=instance_and_params@entry=0x7ffc453e9c80) at ../gobject/gsignal.c:4053
#101 0x00007f2e96302b8c in signal_emit_valist_unlocked (instance=instance@entry=0xa36dc0, signal_id=signal_id@entry=8, detail=detail@entry=0, 
    var_args=var_args@entry=0x7ffc453e9e90) at ../gobject/gsignal.c:3612
#102 0x00007f2e96308832 in g_signal_emit_valist (instance=0xa36dc0, signal_id=8, detail=0, var_args=0x7ffc453e9e90) at ../gobject/gsignal.c:3355
#103 0x00007f2e963088df in g_signal_emit (instance=instance@entry=0xa36dc0, signal_id=<optimized out>, detail=detail@entry=0) at ../gobject/gsignal.c:3675
#104 0x00007f2e95ef9763 in g_application_activate (application=application@entry=0xa36dc0) at ../gio/gapplication.c:2316
#105 0x00007f2e95ef9ad8 in g_application_real_local_command_line (application=0xa36dc0, arguments=0x7ffc453e9fd8, exit_status=0x7ffc453e9fd4)
    at ../gio/gapplication.c:1152
#106 0x00007f2e95ef9c66 in g_application_run (application=0xa36dc0, argc=<optimized out>, argv=<optimized out>) at ../gio/gapplication.c:2546
#107 0x0000000000403de6 in main ()
(gdb) quit
```
it looks to me like use-after-free error. And while the [line that triggers it](https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.38/gtk/gtkwidget.c#L9126) is in GTK code, the trace is pretty complex so it might as well be in Inkscape or gtkmm.

Someone would probably have to go through the source code following the trace and see if there is something weird.

I tried running `env -i DISPLAY=$DISPLAY HOME=$HOME XAUTHORITY=$XAUTHORITY inkscape` and it still does not crash for me.

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Budgie Desktop
Date: Sat, 18 Feb 2023 01:36:41 +0000
Message-ID: <216737.rc1110475747@nixpkgs.nixlore.dev>
In-Reply-To: <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
References: <216737@nixpkgs.nixlore.dev> <216737.patch.1c9ad3ec47cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216737#discussion_r1110475747
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-control-center/default.nix b/pkgs/desktops/budgie/budgie-control-center/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    addToSearchPath "XDG_DATA_DIRS" "${polkit.out}/share"
> +  '';
> +
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      # Sound effects
> +      --prefix XDG_DATA_DIRS : "${budgie-desktop}/share"
> +    )

Budgie Control Center crashes when trying to open the keyboard shortcuts editor:

Crash log:
<pre>
machine # [   61.159377] .budgie-control[1385]: Settings schema 'org.gnome.shell.keybindings' is not installed
machine # [   61.418475] show_signal: 153 callbacks suppressed
machine # [   61.418481] traps: .budgie-control[1385] trap int3 ip:7f80d5ca6657 sp:7ffde24a8dc0 error:0 in libglib-2.0.so.0.7400.3[7f80d5c68000+8d000]
machine # [   61.234970] systemd[1]: Created slice Slice /system/systemd-coredump.
machine # [   61.242551] systemd[1]: Started Process Core Dump (PID 1433/UID 0).
machine # [   63.017588] systemd-coredump[1434]: Process 1385 (.budgie-control) of user 1000 dumped core.
machine #
machine # Module librsvg-2.so.2 without build-id.
machine # Module libpixbufloader-svg.so without build-id.
machine # Module libdconfsettings.so without build-id.
machine # Module libncursesw.so.6 without build-id.
machine # Module libdrm_nouveau.so.2 without build-id.
machine # Module libdrm_amdgpu.so.1 without build-id.
machine # Module libelf.so.0 without build-id.
machine # Module libdrm_radeon.so.1 without build-id.
machine # Module libxcb-xfixes.so.0 without build-id.
machine # Module libxcb-sync.so.1 without build-id.
machine # Module libxcb-present.so.0 without build-id.
machine # Module libxcb-dri3.so.0 without build-id.
machine # Module libxshmfence.so.1 without build-id.
machine # Module libXxf86vm.so.1 without build-id.
machine # Module libxcb-dri2.so.0 without build-id.
machine # Module libxcb-glx.so.0 without build-id.
machine # Module libcluster-samba4.so without build-id.
machine # Module libopus.so.0 without build-id.
machine # Module libvorbisenc.so.2 without build-id.
machine # Module libFLAC.so.12 without build-id.
machine # Module libflag-mapping-samba4.so without build-id.
machine # Module libndr-krb5pac.so.0 without build-id.
machine # Module libcli-ldap-common-samba4.so without build-id.
machine # Module libclidns-samba4.so without build-id.
machine # Module libhcrypto-samba4.so without build-id.
machine # Module libwind-samba4.so without build-id.
machine # Module libheimbase-samba4.so without build-id.
machine # Module libhx509-samba4.so without build-id.
machine # Module libroken-samba4.so without build-id.
machine # Module libmsghdr-samba4.so without build-id.
machine # Module libjansson.so.4 without build-id.
machine # Module libMESSAGING-SEND-samba4.so without build-id.
machine # Module libsamdb.so.0 without build-id.
machine # Module libwbclient.so.0 without build-id.
machine # Module libsamba-modules-samba4.so without build-id.
machine # Module libasn1-samba4.so without build-id.
machine # Module libICE.so.6 without build-id.
machine # Module libSM.so.6 without build-id.
machine # Module libaspell.so.15 without build-id.
machine # Module libsharpyuv.so.0 without build-id.
machine # Module libX11-xcb.so.1 without build-id.
machine # Module libwoff2common.so.1.0.2 without build-id.
machine # Module libogg.so.0 without build-id.
machine # Module libvorbis.so.0 without build-id.
machine # Module liborc-0.4.so.0 without build-id.
machine # Module libevdev.so.2 without build-id.
machine # Module libmtdev.so.1 without build-id.
machine # Module libsndfile.so.1 without build-id.
machine # Module libbrotlicommon.so.1 without build-id.
machine # Module libmd.so.0 without build-id.
machine # Module libunwind-x86_64.so.8 without build-id.
machine # Module libldb.so.2 without build-id.
machine # Module libsamdb-common-samba4.so without build-id.
machine # Module libldbsamba-samba4.so without build-id.
machine # Module libcli-nbt-samba4.so without build-id.
machine # Module libauthkrb5-samba4.so without build-id.
machine # Module libcli-cldap-samba4.so without build-id.
machine # Module libgssapi-samba4.so without build-id.
machine # Module libaddns-samba4.so without build-id.
machine # Module libndr-nbt.so.0 without build-id.
machine # Module libkrb5-samba4.so without build-id.
machine # Module libtdb.so.1 without build-id.
machine # Module libserver-role-samba4.so without build-id.
machine # Module libutil-setid-samba4.so without build-id.
machine # Module libtdb-wrap-samba4.so without build-id.
machine # Module libtime-basic-samba4.so without build-id.
machine # Module libsamba-cluster-support-samba4.so without build-id.
machine # Module libinterfaces-samba4.so without build-id.
machine # Module libmessages-dgm-samba4.so without build-id.
machine # Module libiov-buf-samba4.so without build-id.
machine # Module libtalloc-report-printf-samba4.so without build-id.
machine # Module libserver-id-db-samba4.so without build-id.
machine # Module libsys-rw-samba4.so without build-id.
machine # Module libmessages-util-samba4.so without build-id.
machine # Module libutil-reg-samba4.so without build-id.
machine # Module libsmbd-shim-samba4.so without build-id.
machine # Module libcommon-auth-samba4.so without build-id.
machine # Module libsocket-blocking-samba4.so without build-id.
machine # Module libutil-tdb-samba4.so without build-id.
machine # Module libnpa-tstream-samba4.so without build-id.
machine # Module libsamba-sockets-samba4.so without build-id.
machine # Module libndr-samba-samba4.so without build-id.
machine # Module libdbwrap-samba4.so without build-id.
machine # Module libdcerpc-binding.so.0 without build-id.
machine # Module libsmb-transport-samba4.so without build-id.
machine # Module libcom-err-samba4.so without build-id.
machine # Module libcliauth-samba4.so without build-id.
machine # Module libgensec-samba4.so without build-id.
machine # Module libCHARSET3-samba4.so without build-id.
machine # Module libkrb5samba-samba4.so without build-id.
machine # Module libasn1util-samba4.so without build-id.
machine # Module libssp.so.0 without build-id.
machine # Module libmanette-0.2.so.0 without build-id.
machine # Module libXt.so.6 without build-id.
machine # Module libenchant-2.so.2 without build-id.
machine # Module libwebp.so.7 without build-id.
machine # Module libwebpdemux.so.2 without build-id.
machine # Module libopenjp2.so.7 without build-id.
machine # Module libgstfft-1.0.so.0 without build-id.
machine # Module libgstgl-1.0.so.0 without build-id.
machine # Module libgstapp-1.0.so.0 without build-id.
machine # Module libgstallocators-1.0.so.0 without build-id.
machine # Module libgpg-error.so.0 without build-id.
machine # Module libharfbuzz-icu.so.0 without build-id.
machine # Module libwoff2dec.so.1.0.2 without build-id.
machine # Module libGLESv2.so.2 without build-id.
machine # Module libxslt.so.1 without build-id.
machine # Module libWPEBackend-fdo-1.0.so.1 without build-id.
machine # Module libwpe-1.0.so.1 without build-id.
machine # Module libnghttp2.so.14 without build-id.
machine # Module libpsl.so.5 without build-id.
machine # Module libgcc_s.so.1 without build-id.
machine # Module libstdc++.so.6 without build-id.
machine # Module libicudata.so.72 without build-id.
machine # Module libatomic.so.1 without build-id.
machine # Module liblz4.so.1 without build-id.
machine # Module libzstd.so.1 without build-id.
machine # Module liblzma.so.5 without build-id.
machine # Module libcap.so.2 without build-id.
machine # Module libltdl.so.7 without build-id.
machine # Module libvorbisfile.so.3 without build-id.
machine # Module libgsttag-1.0.so.0 without build-id.
machine # Module libgstbase-1.0.so.0 without build-id.
machine # Module libgstaudio-1.0.so.0 without build-id.
machine # Module libgstvideo-1.0.so.0 without build-id.
machine # Module libunwind.so.8 without build-id.
machine # Module libinput.so.10 without build-id.
machine # Module libdrm.so.2 without build-id.
machine # Module libcogl-pango.so.20 without build-id.
machine # Module libcogl-path.so.20 without build-id.
machine # Module libGLX.so.0 without build-id.
machine # Module libXdmcp.so.6 without build-id.
machine # Module libXau.so.6 without build-id.
machine # Module libGLdispatch.so.0 without build-id.
machine # Module libdatrie.so.1 without build-id.
machine # Module libicui18n.so.72 without build-id.
machine # Module libicuuc.so.72 without build-id.
machine # Module libatspi.so.0 without build-id.
machine # Module libgraphite2.so.3 without build-id.
machine # Module libpcre.so.1 without build-id.
machine # Module libnotify.so.4 without build-id.
machine # Module libgck-2.so.0.0.0 without build-id.
machine # Module libgcr-4.so.0.0.0 without build-id.
machine # Module libkeyutils.so.1 without build-id.
machine # Module libkrb5support.so.0 without build-id.
machine # Module libcom_err.so.3 without build-id.
machine # Module libk5crypto.so.3 without build-id.
machine # Module libcanberra.so.0 without build-id.
machine # Module libdbus-1.so.3 without build-id.
machine # Module libpulsecommon-16.1.so without build-id.
machine # Module libcrack.so.2 without build-id.
machine # Module libgck-1.so.0 without build-id.
machine # Module libgmp.so.10 without build-id.
machine # Module libhogweed.so.6 without build-id.
machine # Module libnettle.so.8 without build-id.
machine # Module libtasn1.so.6 without build-id.
machine # Module libunistring.so.2 without build-id.
machine # Module libidn2.so.0 without build-id.
machine # Module libp11-kit.so.0 without build-id.
machine # Module libgcrypt.so.20 without build-id.
machine # Module libexpat.so.1 without build-id.
machine # Module libbrotlidec.so.1 without build-id.
machine # Module libbz2.so.1 without build-id.
machine # Module libcrypt.so.1 without build-id.
machine # Module libtevent.so.0 without build-id.
machine # Module libtalloc.so.2 without build-id.
machine # Module libbsd.so.0 without build-id.
machine # Module libsecrets3-samba4.so without build-id.
machine # Module libgenrand-samba4.so without build-id.
machine # Module libsamba-debug-samba4.so without build-id.
machine # Module libsamba3-util-samba4.so without build-id.
machine # Module libndr-standard.so.0 without build-id.
machine # Module libsamba-hostconfig.so.0 without build-id.
machine # Module libtevent-util.so.0 without build-id.
machine # Module libsamba-credentials.so.1 without build-id.
machine # Module libdcerpc-samba-samba4.so without build-id.
machine # Module libcli-smb-common-samba4.so without build-id.
machine # Module libgse-samba4.so without build-id.
machine # Module libsamba-errors.so.1 without build-id.
machine # Module libreplace-samba4.so without build-id.
machine # Module libsamba-util.so.0 without build-id.
machine # Module libsmbconf.so.0 without build-id.
machine # Module libmsrpc3-samba4.so without build-id.
machine # Module libsamba-security-samba4.so without build-id.
machine # Module liblibcli-lsa3-samba4.so without build-id.
machine # Module liblibsmb-samba4.so without build-id.
machine # Module libndr.so.3 without build-id.
machine # Module libavahi-client.so.3 without build-id.
machine # Module libavahi-common.so.3 without build-id.
machine # Module libsoup-3.0.so.0 without build-id.
machine # Module libjson-glib-1.0.so.0 without build-id.
machine # Module liblcms2.so.2 without build-id.
machine # Module libseccomp.so.2 without build-id.
machine # Module libudev.so.1 without build-id.
machine # Module libxkbregistry.so.0 without build-id.
machine # Module libsystemd.so.0 without build-id.
machine # Module libcanberra-gtk3.so.0 without build-id.
machine # Module libcogl.so.20 without build-id.
machine # Module libclutter-gtk-1.0.so.0 without build-id.
machine # Module libgstpbutils-1.0.so.0 without build-id.
machine # Module libclutter-gst-3.0.so.0 without build-id.
machine # Module libgstreamer-1.0.so.0 without build-id.
machine # Module libclutter-1.0.so.0 without build-id.
machine # Module libjpeg.so.62 without build-id.
machine # Module libGL.so.1 without build-id.
machine # Module libXrender.so.1 without build-id.
machine # Module libxcb-render.so.0 without build-id.
machine # Module libxcb.so.1 without build-id.
machine # Module libxcb-shm.so.0 without build-id.
machine # Module libpng16.so.16 without build-id.
machine # Module libEGL.so.1 without build-id.
machine # Module libfreetype.so.6 without build-id.
machine # Module libthai.so.0 without build-id.
machine # Module libXinerama.so.1 without build-id.
machine # Module libXrandr.so.2 without build-id.
machine # Module libXcomposite.so.1 without build-id.
machine # Module libXdamage.so.1 without build-id.
machine # Module libXcursor.so.1 without build-id.
machine # Module libXext.so.6 without build-id.
machine # Module libxkbcommon.so.0 without build-id.
machine # Module libXfixes.so.3 without build-id.
machine # Module libtracker-sparql-3.0.so.0 without build-id.
machine # Module libatk-bridge-2.0.so.0 without build-id.
machine # Module libepoxy.so.0 without build-id.
machine # Module libpangoft2-1.0.so.0 without build-id.
machine # Module libharfbuzz.so.0 without build-id.
machine # Module libfribidi.so.0 without build-id.
machine # Module libpcre2-8.so.0 without build-id.
machine # Module libffi.so.8 without build-id.
machine # Module libselinux.so.1 without build-id.
machine # Module libz.so.1 without build-id.
machine # Module libgnome-bluetooth.so.13 without build-id.
machine # Module libmm-glib.so.0 without build-id.
machine # Module libnma.so.0 without build-id.
machine # Module libnm.so.0 without build-id.
machine # Module libkrb5.so.3 without build-id.
machine # Module libgsound.so.0 without build-id.
machine # Module libpulse-mainloop-glib.so.0 without build-id.
machine # Module libpulse.so.0 without build-id.
machine # Module libpwquality.so.1 without build-id.
machine # Module libgcr-base-3.so.1 without build-id.
machine # Module libgnutls.so.30 without build-id.
machine # Module libsecret-1.so.0 without build-id.
machine # Module libfontconfig.so.1 without build-id.
machine # Module libaccountsservice.so.0 without build-id.
machine # Module libsmbclient.so.0 without build-id.
machine # Module libcups.so.2 without build-id.
machine # Module libibus-1.0.so.5 without build-id.
machine # Module libgudev-1.0.so.0 without build-id.
machine # Module libgtop-2.0.so.11 without build-id.
machine # Module libudisks2.so.0 without build-id.
machine # Module libupower-glib.so.3 without build-id.
machine # Module libpolkit-gobject-1.so.0 without build-id.
machine # Module libcolord-gtk.so.1 without build-id.
machine # Module libcolord.so.2 without build-id.
machine # Module libxml2.so.2 without build-id.
machine # Module libwacom.so.9 without build-id.
machine # Module libcheese-gtk.so.25 without build-id.
machine # Module libXi.so.6 without build-id.
machine # Module libcheese.so.8 without build-id.
machine # Module libX11.so.6 without build-id.
machine # Module libatk-1.0.so.0 without build-id.
machine # Module libpango-1.0.so.0 without build-id.
machine # Module libpangocairo-1.0.so.0 without build-id.
machine # Module libhandy-1.so.0 without build-id.
machine # Module .budgie-control-center-wrapped without build-id.
machine # Stack trace of thread 1385:
machine # #0  0x00007f80d5ca6657 g_log_structured_array (libglib-2.0.so.0 + 0x5f657)
machine # #1  0x00007f80d5ca6a7e g_log_default_handler (libglib-2.0.so.0 + 0x5fa7e)
machine # #2  0x00007f80d5ca6ce7 g_logv (libglib-2.0.so.0 + 0x5fce7)
machine # #3  0x00007f80d5ca6f7f g_log (libglib-2.0.so.0 + 0x5ff7f)
machine # #4  0x00007f80d5edebbf g_settings_set_property (libgio-2.0.so.0 + 0xfabbf)
machine # #5  0x00007f80d5d9f6fd object_set_property (libgobject-2.0.so.0 + 0x1c6fd)
machine # #6  0x00007f80d5d9ff88 g_object_new_internal (libgobject-2.0.so.0 + 0x1cf88)
machine # #7  0x00007f80d5da1b53 g_object_new_valist (libgobject-2.0.so.0 + 0x1eb53)
machine # #8  0x00007f80d5da21a9 g_object_new (libgobject-2.0.so.0 + 0x1f1a9)
machine # #9  0x000000000049a093 cc_keyboard_item_load_from_gsettings (.budgie-control-center-wrapped + 0x9a093)
machine # #10 0x000000000049ad6c append_section (.budgie-control-center-wrapped + 0x9ad6c)
machine # #11 0x000000000049b3c5 reload_sections (.budgie-control-center-wrapped + 0x9b3c5)
machine # #12 0x000000000049bafc cc_keyboard_manager_load_shortcuts (.budgie-control-center-wrapped + 0x9bafc)
machine # #13 0x00000000004986c2 cc_keyboard_shortcut_dialog_init (.budgie-control-center-wrapped + 0x986c2)
machine # #14 0x00007f80d5dbc5e9 g_type_create_instance (libgobject-2.0.so.0 + 0x395e9)
machine # #15 0x00007f80d5d9fed0 g_object_new_internal (libgobject-2.0.so.0 + 0x1ced0)
machine # #16 0x00007f80d5da1b53 g_object_new_valist (libgobject-2.0.so.0 + 0x1eb53)
machine # #17 0x00007f80d5da21a9 g_object_new (libgobject-2.0.so.0 + 0x1f1a9)
machine # #18 0x00000000004936c2 keyboard_shortcuts_activated (.budgie-control-center-wrapped + 0x936c2)
machine # #19 0x00007f80d5d9a420 g_closure_invoke (libgobject-2.0.so.0 + 0x17420)
machine # #20 0x00007f80d5dad3d6 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2a3d6)
machine # #21 0x00007f80d5db42ed g_signal_emit_valist (libgobject-2.0.so.0 + 0x312ed)
machine # #22 0x00007f80d5db456f g_signal_emit (libgobject-2.0.so.0 + 0x3156f)
machine # #23 0x00007f80d55ab4c9 gtk_list_box_multipress_gesture_released (libgtk-3.so.0 + 0x1f24c9)
machine # #24 0x00007f80d545d3a9 _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv (libgtk-3.so.0 + 0xa43a9)
machine # #25 0x00007f80d5d9a619 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17619)
machine # #26 0x00007f80d5db42b7 g_signal_emit_valist (libgobject-2.0.so.0 + 0x312b7)
machine # #27 0x00007f80d5db456f g_signal_emit (libgobject-2.0.so.0 + 0x3156f)
machine # #28 0x00007f80d5569006 gtk_gesture_multi_press_end (libgtk-3.so.0 + 0x1b0006)
machine # #29 0x00007f80d5d9d3c2 g_cclosure_marshal_VOID__BOXEDv (libgobject-2.0.so.0 + 0x1a3c2)
machine # #30 0x00007f80d5d9a619 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17619)
machine # #31 0x00007f80d5db42b7 g_signal_emit_valist (libgobject-2.0.so.0 + 0x312b7)
machine # #32 0x00007f80d5db456f g_signal_emit (libgobject-2.0.so.0 + 0x3156f)
machine # #33 0x00007f80d5566143 _gtk_gesture_check_recognized (libgtk-3.so.0 + 0x1ad143)
machine # #34 0x00007f80d5567723 gtk_gesture_handle_event (libgtk-3.so.0 + 0x1ae723)
machine # #35 0x00007f80d556a7d5 gtk_gesture_single_handle_event (libgtk-3.so.0 + 0x1b17d5)
machine # #36 0x00007f80d5530a81 gtk_event_controller_handle_event (libgtk-3.so.0 + 0x177a81)
machine # #37 0x00007f80d56fa88d _gtk_widget_run_controllers (libgtk-3.so.0 + 0x34188d)
machine # #38 0x00007f80d5456a54 _gtk_marshal_BOOLEAN__BOXEDv (libgtk-3.so.0 + 0x9da54)
machine # #39 0x00007f80d5d9a619 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x17619)
machine # #40 0x00007f80d5db381e g_signal_emit_valist (libgobject-2.0.so.0 + 0x3081e)
machine # #41 0x00007f80d5db456f g_signal_emit (libgobject-2.0.so.0 + 0x3156f)
machine # #42 0x00007f80d56fc214 gtk_widget_event_internal.part.0 (libgtk-3.so.0 + 0x343214)
machine # #43 0x00007f80d55b145e propagate_event (libgtk-3.so.0 + 0x1f845e)
machine # #44 0x00007f80d55b2e26 gtk_main_do_event (libgtk-3.so.0 + 0x1f9e26)
machine # #45 0x00007f80d52ec705 _gdk_event_emit (libgdk-3.so.0 + 0x3f705)
machine # #46 0x00007f80d53449d2 gdk_event_source_dispatch (libgdk-3.so.0 + 0x979d2)
machine # #47 0x00007f80d5c9f609 g_main_context_dispatch (libglib-2.0.so.0 + 0x58609)
machine # #48 0x00007f80d5c9f898 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58898)
machine # #49 0x00007f80d5c9f92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
machine # #50 0x00007f80d5ec7e3d g_application_run (libgio-2.0.so.0 + 0xe3e3d)
machine # #51 0x000000000045ccdd main (.budgie-control-center-wrapped + 0x5ccdd)
machine # #52 0x00007f80d3f9d24e __libc_start_call_main (libc.so.6 + 0x2924e)
machine # #53 0x00007f80d3f9d309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
machine # #54 0x000000000045cf15 _start (.budgie-control-center-wrapped + 0x5cf15)
machine #
machine # Stack trace of thread 1387:
machine # #0  0x00007f80d4076759 __poll (libc.so.6 + 0x102759)
machine # #1  0x00007f80d5c9f80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
machine # #2  0x00007f80d5c9f92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
machine # #3  0x00007f80d5c9f971 glib_worker_main (libglib-2.0.so.0 + 0x58971)
machine # #4  0x00007f80d5cc9e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
machine # #5  0x00007f80d3ffce86 start_thread (libc.so.6 + 0x88e86)
machine # #6  0x00007f80d4083d30 __clone3 (libc.so.6 + 0x10fd30)
machine #
machine # Stack trace of thread 1388:
machine # #0  0x00007f80d4076759 __poll (libc.so.6 + 0x102759)
machine # #1  0x00007f80d5c9f80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
machine # #2  0x00007f80d5c9fb4f g_main_loop_run (libglib-2.0.so.0 + 0x58b4f)
machine # #3  0x00007f80d5f02d46 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11ed46)
machine # #4  0x00007f80d5cc9e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
machine # #5  0x00007f80d3ffce86 start_thread (libc.so.6 + 0x88e86)
machine # #6  0x00007f80d4083d30 __clone3 (libc.so.6 + 0x10fd30)
machine #
machine # Stack trace of thread 1389:
machine # #0  0x00007f80d3ff97d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
machine # #1  0x00007f80d3ffc202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
machine # #2  0x00007f80c53f1cf9 cnd_wait (swrast_dri.so + 0x10bcf9)
machine # #3  0x00007f80c53a3eab util_queue_thread_func (swrast_dri.so + 0xbdeab)
machine # #4  0x00007f80c53f1c37 impl_thrd_routine (swrast_dri.so + 0x10bc37)
machine # #5  0x00007f80d3ffce86 start_thread (libc.so.6 + 0x88e86)
machine # #6  0x00007f80d4083d30 __clone3 (libc.so.6 + 0x10fd30)
machine #
machine # Stack trace of thread 1398:
machine # #0  0x00007f80d407bd3d syscall (libc.so.6 + 0x107d3d)
machine # #1  0x00007f80d5cf4690 g_cond_wait_until (libglib-2.0.so.0 + 0xad690)
machine # #2  0x00007f80d5c6d8a1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x268a1)
machine # #3  0x00007f80d5c6de91 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x26e91)
machine # #4  0x00007f80d5cca6cd g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x836cd)
machine # #5  0x00007f80d5cc9e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
machine # #6  0x00007f80d3ffce86 start_thread (libc.so.6 + 0x88e86)
machine # #7  0x00007f80d4083d30 __clone3 (libc.so.6 + 0x10fd30)
machine #
machine # Stack trace of thread 1399:
machine # #0  0x00007f80d4076759 __poll (libc.so.6 + 0x102759)
machine # #1  0x00007f80d5c9f80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
machine # #2  0x00007f80d5c9f92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
machine # #3  0x00007f80c404b4ad dconf_gdbus_worker_thread (libdconfsettings.so + 0xb4ad)
machine # #4  0x00007f80d5cc9e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
machine # #5  0x00007f80d3ffce86 start_thread (libc.so.6 + 0x88e86)
machine # #6  0x00007f80d4083d30 __clone3 (libc.so.6 + 0x10fd30)
machine # ELF object binary architecture: AMD x86-64
</pre>

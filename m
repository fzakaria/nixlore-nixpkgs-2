From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flameshot segfaults when invoked through global shortcut in KDE
Date: Tue, 28 Feb 2023 20:09:20 +0000
Message-ID: <183730.c1448815728@nixpkgs.nixlore.dev>
In-Reply-To: <183730@nixpkgs.nixlore.dev>
References: <183730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183730#issuecomment-1448815728
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem but a different process core dump when trying to *save* the image (copying to clipboard does work):

```
Feb 28 20:39:39 schwarzbaer .flameshot-wrap[397071]: No GSettings schemas are installed on the system
Feb 28 20:39:39 schwarzbaer kernel: traps: .flameshot-wrap[397071] trap int3 ip:7f6152df1657 sp:7ffff5bc8ad0 error:0 in libglib-2.0.so.0.7400.3[7f6152db3000+8d000]
Feb 28 20:39:40 schwarzbaer systemd[1]: Started Process Core Dump (PID 397096/UID 0).
Feb 28 20:39:40 schwarzbaer systemd-coredump[397097]: [🡕] Process 397071 (.flameshot-wrap) of user 1000 dumped core.

                                                      Module libncursesw.so.6 without build-id.
                                                      Module libdrm_nouveau.so.2 without build-id.
                                                      Module libdrm_amdgpu.so.1 without build-id.
                                                      Module libelf.so.0 without build-id.
                                                      Module libdrm_radeon.so.1 without build-id.
                                                      Module libxcb-present.so.0 without build-id.
                                                      Module libxcb-dri3.so.0 without build-id.
                                                      Module libxshmfence.so.1 without build-id.
                                                      Module libXxf86vm.so.1 without build-id.
                                                      Module libxcb-dri2.so.0 without build-id.
                                                      Module libdrm.so.2 without build-id.
                                                      Module libxcb-glx.so.0 without build-id.
                                                      Module libqxcb-glx-integration.so without build-id.
                                                      Module libqsvgicon.so without build-id.
                                                      Module libQt5X11Extras.so.5 without build-id.
                                                      Module adwaita.so without build-id.
                                                      Module libdconfsettings.so without build-id.
                                                      Module libcomposeplatforminputcontextplugin.so without build-id.
                                                      Module libpcre.so.1 without build-id.
                                                      Module libdatrie.so.1 without build-id.
                                                      Module libxml2.so.2 without build-id.
                                                      Module libjson-glib-1.0.so.0 without build-id.
                                                      Module libatspi.so.0 without build-id.
                                                      Module libffi.so.8 without build-id.
                                                      Module libselinux.so.1 without build-id.
                                                      Module libjpeg.so.62 without build-id.
                                                      Module libEGL.so.1 without build-id.
                                                      Module libthai.so.0 without build-id.
                                                      Module libXinerama.so.1 without build-id.
                                                      Module libXrandr.so.2 without build-id.
                                                      Module libXcomposite.so.1 without build-id.
                                                      Module libXdamage.so.1 without build-id.
                                                      Module libtracker-sparql-3.0.so.0 without build-id.
                                                      Module libatk-bridge-2.0.so.0 without build-id.
                                                      Module libXi.so.6 without build-id.
                                                      Module libepoxy.so.0 without build-id.
                                                      Module libfribidi.so.0 without build-id.
                                                      Module libpangoft2-1.0.so.0 without build-id.
                                                      Module libadwaitaqtpriv.so.1 without build-id.
                                                      Module libatk-1.0.so.0 without build-id.
                                                      Module libpango-1.0.so.0 without build-id.
                                                      Module libpangocairo-1.0.so.0 without build-id.
                                                      Module libadwaitaqt.so.1 without build-id.
                                                      Module libqgnomeplatform.so without build-id.
                                                      Module libqgnomeplatformtheme.so without build-id.
                                                      Module libXfixes.so.3 without build-id.
                                                      Module libXrender.so.1 without build-id.
                                                      Module libXcursor.so.1 without build-id.
                                                      Module libxcb-util.so.1 without build-id.
                                                      Module libexpat.so.1 without build-id.
                                                      Module libxkbcommon.so.0 without build-id.
                                                      Module libxkbcommon-x11.so.0 without build-id.
                                                 Module libICE.so.6 without build-id.
                                                      Module libSM.so.6 without build-id.
                                                      Module libxcb-xinput.so.0 without build-id.
                                                      Module libxcb-xkb.so.1 without build-id.
                                                      Module libxcb-xinerama.so.0 without build-id.
                                                      Module libxcb-xfixes.so.0 without build-id.
                                                      Module libxcb-sync.so.1 without build-id.
                                                      Module libxcb-shape.so.0 without build-id.
                                                      Module libxcb-render.so.0 without build-id.
                                                      Module libxcb-render-util.so.0 without build-id.
                                                      Module libxcb-randr.so.0 without build-id.
                                                      Module libxcb-keysyms.so.1 without build-id.
                                                      Module libxcb-shm.so.0 without build-id.
                                                      Module libxcb-image.so.0 without build-id.
                                                      Module libxcb-icccm.so.4 without build-id.
                                                      Module libX11-xcb.so.1 without build-id.
                                                      Module libfontconfig.so.1 without build-id.
                                                      Module libQt5XcbQpa.so.5 without build-id.
                                                      Module libqxcb.so without build-id.
                                                      Module libbrotlicommon.so.1 without build-id.
                                                      Module libXdmcp.so.6 without build-id.
                                                      Module libXau.so.6 without build-id.
                                                      Module libbrotlidec.so.1 without build-id.
                                                      Module libbz2.so.1 without build-id.
                                                      Module libcap.so.2 without build-id.
                                                      Module libxcb.so.1 without build-id.
                                                      Module libpcre2-8.so.0 without build-id.
                                                      Module libgraphite2.so.3 without build-id.
                                                      Module libfreetype.so.6 without build-id.
                                                      Module libkeyutils.so.1 without build-id.
                                                      Module libkrb5support.so.0 without build-id.
                                                      Module libcom_err.so.3 without build-id.
                                                      Module libk5crypto.so.3 without build-id.
                                                      Module libkrb5.so.3 without build-id.
                                                      Module libsystemd.so.0 without build-id.
                                                      Module libGLdispatch.so.0 without build-id.
                                                      Module libXext.so.6 without build-id.
                                                      Module libX11.so.6 without build-id.
                                                      Module libGLX.so.0 without build-id.
                                                      Module libzstd.so.1 without build-id.
                                                      Module libpcre2-16.so.0 without build-id.
                                                      Module libicudata.so.72 without build-id.
                                                      Module libicuuc.so.72 without build-id.
                                                      Module libicui18n.so.72 without build-id.
                                                      Module libharfbuzz.so.0 without build-id.
                                                      Module libpng16.so.16 without build-id.
                                                      Module libgssapi_krb5.so.2 without build-id.
                                                      Module libdbus-1.so.3 without build-id.
                                                      Module libz.so.1 without build-id.
                                                      Module libGL.so.1 without build-id.
                                                      Module libgcc_s.so.1 without build-id.
                                                      Module libstdc++.so.6 without build-id.
                                                      Module libQt5Core.so.5 without build-id.
                                                   Module libQt5Widgets.so.5 without build-id.
                                                      Module libQt5Network.so.5 without build-id.
                                                      Module libQt5DBus.so.5 without build-id.
                                                      Module libQt5Svg.so.5 without build-id.
                                                      Module .flameshot-wrapped without build-id.
                                                      Stack trace of thread 397071:
                                                      #0  0x00007f6152df1657 g_log_structured_array (libglib-2.0.so.0 + 0x5f657)
                                                      #1  0x00007f6152df1a7e g_log_default_handler (libglib-2.0.so.0 + 0x5fa7e)
                                                      #2  0x00007f6152df1ce7 g_logv (libglib-2.0.so.0 + 0x5fce7)
                                                      #3  0x00007f6152df1f7f g_log (libglib-2.0.so.0 + 0x5ff7f)
                                                      #4  0x00007f614417fbe2 g_settings_set_property (libgio-2.0.so.0 + 0xfabe2)
                                                      #5  0x00007f61440406fd object_set_property (libgobject-2.0.so.0 + 0x1c6fd)
                                                      #6  0x00007f6144040f88 g_object_new_internal (libgobject-2.0.so.0 + 0x1cf88)
                                                      #7  0x00007f6144042b53 g_object_new_valist (libgobject-2.0.so.0 + 0x1eb53)
                                                      #8  0x00007f61440431a9 g_object_new (libgobject-2.0.so.0 + 0x1f1a9)
                                                      #9  0x00007f613f1aeb3c _gtk_file_chooser_get_settings_for_widget (libgtk-3.so.0 + 0x187b3c)
                                                      #10 0x00007f613f1afc07 gtk_file_chooser_widget_get_default_size (libgtk-3.so.0 + 0x188c07)
                                                      #11 0x00007f613f1aa0d7 file_chooser_widget_default_size_changed (libgtk-3.so.0 + 0x1830d7)
                                                      #12 0x00007f614403b420 g_closure_invoke (libgobject-2.0.so.0 + 0x17420)
                                                      #13 0x00007f614404e3d6 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2a3d6)
                                                      #14 0x00007f61440552ed g_signal_emit_valist (libgobject-2.0.so.0 + 0x312ed)
                                                      #15 0x00007f6144055788 g_signal_emit_by_name (libgobject-2.0.so.0 + 0x31788)
                                                      #16 0x00007f61440406fd object_set_property (libgobject-2.0.so.0 + 0x1c6fd)
                                                      #17 0x00007f614404336f g_object_setv (libgobject-2.0.so.0 + 0x1f36f)
                                                      #18 0x00007f614404441b g_object_set_property (libgobject-2.0.so.0 + 0x2041b)
                                                      #19 0x00007f61440406fd object_set_property (libgobject-2.0.so.0 + 0x1c6fd)
                                                      #20 0x00007f614404377c g_object_set_valist (libgobject-2.0.so.0 + 0x1f77c)
                                                      #21 0x00007f61440442ec g_object_set (libgobject-2.0.so.0 + 0x202ec)
                                                      #22 0x00007f61445f220f _ZN21QGtk3FileDialogHelperC1Ev (libqgnomeplatformtheme.so + 0x1c20f)
                                                      #23 0x00007f61445ef6f5 _ZNK19QGnomePlatformTheme26createPlatformDialogHelperEN14QPlatformTheme10DialogTypeE (libqgnomeplatformtheme.so + 0x196f5)
                                                      #24 0x00007f6156fc61fd _ZNK14QDialogPrivate14platformHelperEv (libQt5Widgets.so.5 + 0x37a1fd)
                                                      #25 0x00007f6156fdb409 _ZN18QFileDialogPrivate4initERK15QFileDialogArgs (libQt5Widgets.so.5 + 0x38f409)
                                                      #26 0x00007f6156fdb9fb _ZN11QFileDialogC2EP7QWidgetRK7QStringS4_S4_ (libQt5Widgets.so.5 + 0x38f9fb)
                                                      #27 0x00000000004aba15 _Z18ShowSaveFileDialogRK7QStringS1_ (.flameshot-wrapped + 0xaba15)
                                                      #28 0x00000000004ad2c2 _Z19saveToFilesystemGUIRK7QPixmap (.flameshot-wrapped + 0xad2c2)
                                                      #29 0x00000000004924f0 _ZN9Flameshot13exportCaptureE7QPixmapR5QRectRK14CaptureRequest (.flameshot-wrapped + 0x924f0)
                                                      #30 0x00000000004c57a1 _ZN13CaptureWidgetD1Ev (.flameshot-wrapped + 0xc57a1)
                                                      #31 0x00000000004c5ba9 _ZN13CaptureWidgetD0Ev (.flameshot-wrapped + 0xc5ba9)
                                                      #32 0x00007f615632193f _ZN7QObject5eventEP6QEvent (libQt5Core.so.5 + 0x2f793f)
                                                      #33 0x00007f6156dbcffe _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x170ffe)
                                                      #34 0x00007f61562f55c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x2cb5c8)
                                                      #35 0x00007f61562f8601 _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt5Core.so.5 + 0x2ce601)
                                                      #36 0x00007f615634e8a3 n/a (libQt5Core.so.5 + 0x3248a3)
                                                      #37 0x00007f6152dea609 g_main_context_dispatch (libglib-2.0.so.0 + 0x58609)
                                                      #38 0x00007f6152dea898 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58898)
                                                      #39 0x00007f6152dea92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
                                                      #40 0x00007f615634df66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
                                                      #41 0x00007f61562f3fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
                                                      #42 0x00007f61562fc4c6 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x2d24c6)
                                                      #43 0x00000000004588da main (.flameshot-wrapped + 0x588da)
                                                      #44 0x00007f6155b2a24e __libc_start_call_main (libc.so.6 + 0x2924e)
                                                      #45 0x00007f6155b2a309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                                                      #46 0x0000000000459f45 _start (.flameshot-wrapped + 0x59f45)
                                                     Stack trace of thread 397073:
                                                      #0  0x00007f6155c03759 __poll (libc.so.6 + 0x102759)
                                                      #1  0x00007f615276ed12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
                                                      #2  0x00007f6152770fea xcb_wait_for_event (libxcb.so.1 + 0xffea)
                                                      #3  0x00007f61450611f0 n/a (libQt5XcbQpa.so.5 + 0x691f0)
                                                      #4  0x00007f61560ff5fc n/a (libQt5Core.so.5 + 0xd55fc)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397080:
                                                      #0  0x00007f6155b867d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                      #1  0x00007f6155b89202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                                                      #2  0x00007f612dee2cf9 cnd_wait (iris_dri.so + 0x10bcf9)
                                                      #3  0x00007f612de94eab util_queue_thread_func (iris_dri.so + 0xbdeab)
                                                      #4  0x00007f612dee2c37 impl_thrd_routine (iris_dri.so + 0x10bc37)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397072:
                                                      #0  0x00007f6155c03759 __poll (libc.so.6 + 0x102759)
                                                      #1  0x00007f6152dea80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
                                                      #2  0x00007f6152dea92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
                                                      #3  0x00007f615634df66 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x323f66)
                                                      #4  0x00007f61562f3fc3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c9fc3)
                                                      #5  0x00007f61560fe287 _ZN7QThread4execEv (libQt5Core.so.5 + 0xd4287)
                                                      #6  0x00007f61574c64b7 n/a (libQt5DBus.so.5 + 0x194b7)
                                                      #7  0x00007f61560ff5fc n/a (libQt5Core.so.5 + 0xd55fc)
                                                      #8  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #9  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397075:
                                                      #0  0x00007f6155c03759 __poll (libc.so.6 + 0x102759)
                                                      #1  0x00007f6152dea80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
                                                      #2  0x00007f6152dea92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
                                                      #3  0x00007f613e6144ad dconf_gdbus_worker_thread (libdconfsettings.so + 0xb4ad)
                                                      #4  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397074:
                                                      #0  0x00007f6155c03759 __poll (libc.so.6 + 0x102759)
                                                      #1  0x00007f6152dea80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
                                                      #2  0x00007f6152dea92c g_main_context_iteration (libglib-2.0.so.0 + 0x5892c)
                                                      #3  0x00007f6152dea971 glib_worker_main (libglib-2.0.so.0 + 0x58971)
                                                      #4  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397076:
                                                      #0  0x00007f6155c03759 __poll (libc.so.6 + 0x102759)
                                                      #1  0x00007f6152dea80e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5880e)
                                                      #2  0x00007f6152deab4f g_main_loop_run (libglib-2.0.so.0 + 0x58b4f)
                                                      #3  0x00007f61441a3d46 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x11ed46)
                                                      #4  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397081:
                                                      #0  0x00007f6155b867d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                      #1  0x00007f6155b89202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                                                      #2  0x00007f612dee2cf9 cnd_wait (iris_dri.so + 0x10bcf9)
                                                      #3  0x00007f612de94eab util_queue_thread_func (iris_dri.so + 0xbdeab)
                                                      #4  0x00007f612dee2c37 impl_thrd_routine (iris_dri.so + 0x10bc37)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397079:
                                                      #0  0x00007f6155b867d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                      #1  0x00007f6155b89202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                                                      #2  0x00007f612dee2cf9 cnd_wait (iris_dri.so + 0x10bcf9)
                                                      #3  0x00007f612de94eab util_queue_thread_func (iris_dri.so + 0xbdeab)
                                                      #4  0x00007f612dee2c37 impl_thrd_routine (iris_dri.so + 0x10bc37)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397078:
                                                      #0  0x00007f6155b867d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                                                      #1  0x00007f6155b89202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                                                      #2  0x00007f612dee2cf9 cnd_wait (iris_dri.so + 0x10bcf9)
                                                      #3  0x00007f612de94eab util_queue_thread_func (iris_dri.so + 0xbdeab)
                                                      #4  0x00007f612dee2c37 impl_thrd_routine (iris_dri.so + 0x10bc37)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397087:
                                                      #0  0x00007f6155c08d3d syscall (libc.so.6 + 0x107d3d)
                                                      #1  0x00007f6152e3f690 g_cond_wait_until (libglib-2.0.so.0 + 0xad690)
                                                      #2  0x00007f6152db88a1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x268a1)
                                                      #3  0x00007f6152e15872 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x83872)
                                                      #4  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397095:
                                                      #0  0x00007f6155c08d3d syscall (libc.so.6 + 0x107d3d)
                                                      #1  0x00007f6152e3f690 g_cond_wait_until (libglib-2.0.so.0 + 0xad690)
                                                      #2  0x00007f6152db88a1 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x268a1)
                                                      #3  0x00007f6152e15872 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x83872)
                                                      #4  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #5  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #6  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397088:
                                                      #0  0x00007f6155bfefbb statfs (libc.so.6 + 0xfdfbb)
                                                      #1  0x00007f61441bafdb g_local_file_query_filesystem_info (libgio-2.0.so.0 + 0x135fdb)
                                                      #2  0x00007f61440ed021 query_filesystem_info_async_thread (libgio-2.0.so.0 + 0x68021)
                                                      #3  0x00007f614413bbf3 g_task_thread_pool_thread (libgio-2.0.so.0 + 0xb6bf3)
                                                      #4  0x00007f6152e1581a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8381a)
                                                      #5  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #6  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #7  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)

                                                      Stack trace of thread 397094:
                                                      #0  0x00007f6155bfefbb statfs (libc.so.6 + 0xfdfbb)
                                                      #1  0x00007f61441bafdb g_local_file_query_filesystem_info (libgio-2.0.so.0 + 0x135fdb)
                                                      #2  0x00007f61440ed021 query_filesystem_info_async_thread (libgio-2.0.so.0 + 0x68021)
                                                      #3  0x00007f614413bbf3 g_task_thread_pool_thread (libgio-2.0.so.0 + 0xb6bf3)
                                                      #4  0x00007f6152e1581a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x8381a)
                                                      #5  0x00007f6152e14e4d g_thread_proxy (libglib-2.0.so.0 + 0x82e4d)
                                                      #6  0x00007f6155b89e86 start_thread (libc.so.6 + 0x88e86)
                                                      #7  0x00007f6155c10d30 __clone3 (libc.so.6 + 0x10fd30)
                                                      ELF object binary architecture: AMD x86-64

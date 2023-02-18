From: "Jegp" <Jegp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoom-us renders a black screen on Wayland
Date: Sat, 18 Feb 2023 16:18:32 +0000
Message-ID: <183657.c1435709363@nixpkgs.nixlore.dev>
In-Reply-To: <183657@nixpkgs.nixlore.dev>
References: <183657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183657#issuecomment-1435709363
X-GitHub-Login: Jegp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt the system with nixos-unstable using nouveau drivers. I still get a black screen and it's crashing with the following coredump:

Coredump for Zoom
```           PID: 14204 (.zoom)
           UID: 1000 (jens)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Sat 2023-02-18 17:14:08 CET (4min 1s ago)
  Command Line: $'/nix/store/dvxy5gkkxcrv9v2dnb7irz4885qbfc50-zoom-5.11.3.3882/opt/zoom/.zoom --use-gl=egl'
    Executable: /nix/store/dvxy5gkkxcrv9v2dnb7irz4885qbfc50-zoom-5.11.3.3882/opt/zoom/.zoom
 Control Group: /user.slice/user-1000.slice/session-1.scope
          Unit: session-1.scope
         Slice: user-1000.slice
       Session: 1
     Owner UID: 1000 (jens)
       Boot ID: 623b4b8ece9c4e6cb72c445f65f4793a
    Machine ID: e8583586ad9747d19349255975905f52
      Hostname: sth
       Storage: /var/lib/systemd/coredump/core.\x2ezoom.1000.623b4b8ece9c4e6cb72c445f65f4793a.14204.1676736848000000.zst (present)
  Size on Disk: 9.0M
       Message: Process 14204 (.zoom) of user 1000 dumped core.
                
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libxcb-dri2.so.0 without build-id.
                Module libglapi.so.0 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libxcb-xkb.so.1 without build-id.
                Module libxkbcommon-x11.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libudev.so.1 without build-id.
                Module libgpg-error.so.0 without build-id.
                Module libgmp.so.10 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libnettle.so.8 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.2 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module liblz4.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libgcrypt.so.20 without build-id.
                Module libcap.so.2 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libEGL.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libsystemd.so.0 without build-id.
                Module libpcre.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libselinux.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libXi.so.6 without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libcups.so.2 without build-id.
                Module libatspi.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libatk-bridge-2.0.so.0 without build-id.
                Module libatk-1.0.so.0 without build-id.
                Module libnspr4.so without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libGL.so.1 without build-id.
                Module libdbus-1.so.3 without build-id.
                Module libdrm.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-xtest.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libxcb.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Stack trace of thread 14204:
                #0  0x00007f1d72c89c1f __pthread_kill_implementation (libc.so.6 + 0x87c1f)
                #1  0x00007f1d72c3f042 raise (libc.so.6 + 0x3d042)
                #2  0x00007f1d72c2a49c abort (libc.so.6 + 0x2849c)
                #3  0x00007f1d73285fec _ZNK14QMessageLogger5fatalEPKcz (libQt5Core.so.5 + 0x85fec)
                #4  0x00007f1d7639e6aa _ZN13QSGRenderLoop28handleContextCreationFailureEP12QQuickWindowb (libQt5Quick.so.5 + 0x19e6aa)
                #5  0x00007f1d7639f7f3 _ZN22QSGGuiThreadRenderLoop12renderWindowEP12QQuickWindow (libQt5Quick.so.5 + 0x19f7f3)
                #6  0x00007f1d763a006d _ZN22QSGGuiThreadRenderLoop15exposureChangedEP12QQuickWindow (libQt5Quick.so.5 + 0x1a006d)
                #7  0x00007f1d74b5ff3b _ZN7QWindow5eventEP6QEvent (libQt5Gui.so.5 + 0x15ff3b)
                #8  0x00007f1d76416ca5 _ZN12QQuickWindow5eventEP6QEvent (libQt5Quick.so.5 + 0x216ca5)
                #9  0x00007f1d759608fc _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x1608fc)
                #10 0x00007f1d75967a20 _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x167a20)
                #11 0x00007f1d734754e8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x2754e8)
                #12 0x00007f1d74b56972 _ZN22QGuiApplicationPrivate18processExposeEventEPN29QWindowSystemInterfacePrivate11ExposeEventE (libQt5Gui.so.5 + 0x156972)
                #13 0x00007f1d74b56b9d _ZN22QGuiApplicationPrivate24processWindowSystemEventEPN29QWindowSystemInterfacePrivate17WindowSystemEventE (libQt5Gui.so.5 + 0x156b9d)
                #14 0x00007f1d74b3402b _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Gui.so.5 + 0x13402b)
                #15 0x00007f1d34c6bf0a _ZL17xcbSourceDispatchP8_GSourcePFiPvES1_ (libQt5XcbQpa.so.5 + 0x6bf0a)
                #16 0x00007f1d76ddfdfb g_main_context_dispatch (libglib-2.0.so.0 + 0x56dfb)
                #17 0x00007f1d76de00a8 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x570a8)
                #18 0x00007f1d76de015f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                #19 0x00007f1d734cc8ff _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2cc8ff)
                #20 0x00007f1d73473daa _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x273daa)
                #21 0x00007f1d7347c7f0 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x27c7f0)
                #22 0x000055922f42bdbc n/a (.zoom + 0x62bdbc)
                #23 0x00007f1d72c2b237 __libc_start_call_main (libc.so.6 + 0x29237)
                #24 0x00007f1d72c2b2f5 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x292f5)
                #25 0x000055922f90539c n/a (.zoom + 0xb0539c)
                
                Stack trace of thread 14217:
                #0  0x00007f1d72cd6c9f wait4 (libc.so.6 + 0xd4c9f)
                #1  0x00007f1d7c0fd46d n/a (libcef.so + 0x4efd46d)
                #2  0x00007f1d7c0fb9e0 n/a (libcef.so + 0x4efb9e0)
                #3  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #4  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #5  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14207:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d7a59bcb2 n/a (libcef.so + 0x339bcb2)
                #2  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14218:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d76de003e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                #2  0x00007f1d76de015f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                #3  0x00007f1d7c07a123 n/a (libcef.so + 0x4e7a123)
                #4  0x00007f1d7c0c6c90 n/a (libcef.so + 0x4ec6c90)
                #5  0x00007f1d7c098d3b n/a (libcef.so + 0x4e98d3b)
                #6  0x00007f1d7bf81ccd n/a (libcef.so + 0x4d81ccd)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14221:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x00007f1d7c0fe78b n/a (libcef.so + 0x4efe78b)
                #3  0x00007f1d7c0feeb8 n/a (libcef.so + 0x4efeeb8)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d6bd3 n/a (libcef.so + 0x4ed6bd3)
                #6  0x00007f1d7c0d67fd n/a (libcef.so + 0x4ed67fd)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14231:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d7c0fe61d n/a (libcef.so + 0x4efe61d)
                #3  0x00007f1d7c0feea1 n/a (libcef.so + 0x4efeea1)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d695f n/a (libcef.so + 0x4ed695f)
                #6  0x00007f1d7c0d682d n/a (libcef.so + 0x4ed682d)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14233:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d81f6cd12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
                #2  0x00007f1d81f6f06a xcb_wait_for_event (libxcb.so.1 + 0x1006a)
                #3  0x00007f1d34c6af00 _ZN14QXcbEventQueue3runEv (libQt5XcbQpa.so.5 + 0x6af00)
                #4  0x00007f1d732a6163 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa6163)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14224:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d7c0fe61d n/a (libcef.so + 0x4efe61d)
                #3  0x00007f1d7c0feea1 n/a (libcef.so + 0x4efeea1)
                #4  0x00007f1d7c0feb4f n/a (libcef.so + 0x4efeb4f)
                #5  0x00007f1d7c079b28 n/a (libcef.so + 0x4e79b28)
                #6  0x00007f1d7c0c6c90 n/a (libcef.so + 0x4ec6c90)
                #7  0x00007f1d7c098d3b n/a (libcef.so + 0x4e98d3b)
                #8  0x00007f1d7c0ded68 n/a (libcef.so + 0x4eded68)
                #9  0x00007f1d7c0deef2 n/a (libcef.so + 0x4edeef2)
                #10 0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #11 0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #12 0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14223:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x00007f1d7c0fe78b n/a (libcef.so + 0x4efe78b)
                #3  0x00007f1d7c0feeb8 n/a (libcef.so + 0x4efeeb8)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d6bd3 n/a (libcef.so + 0x4ed6bd3)
                #6  0x00007f1d7c0d67fd n/a (libcef.so + 0x4ed67fd)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14225:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x00007f1d7c0fe78b n/a (libcef.so + 0x4efe78b)
                #3  0x00007f1d7c0feeb8 n/a (libcef.so + 0x4efeeb8)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d695f n/a (libcef.so + 0x4ed695f)
                #6  0x00007f1d7c0d67fd n/a (libcef.so + 0x4ed67fd)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14253:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231acbf5a n/a (.zoom + 0x2ccbf5a)
                #2  0x0000559231abcd2e n/a (.zoom + 0x2cbcd2e)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14229:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d7c0fe61d n/a (libcef.so + 0x4efe61d)
                #3  0x00007f1d7c0feea1 n/a (libcef.so + 0x4efeea1)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d6bd3 n/a (libcef.so + 0x4ed6bd3)
                #6  0x00007f1d7c0d685d n/a (libcef.so + 0x4ed685d)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14257:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d72ed5850 _ZNSt18condition_variable4waitERSt11unique_lockISt5mutexE (libstdc++.so.6 + 0xd5850)
                #3  0x0000559231b7569d n/a (.zoom + 0x2d7569d)
                #4  0x00007f1d72edb452 n/a (libstdc++.so.6 + 0xdb452)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14219:
                #0  0x00007f1d72d0a2cf epoll_wait (libc.so.6 + 0x1082cf)
                #1  0x00007f1d7c26243d n/a (libcef.so + 0x506243d)
                #2  0x00007f1d7c25fed7 n/a (libcef.so + 0x505fed7)
                #3  0x00007f1d7c11e0b1 n/a (libcef.so + 0x4f1e0b1)
                #4  0x00007f1d7c0c6c90 n/a (libcef.so + 0x4ec6c90)
                #5  0x00007f1d7c098d3b n/a (libcef.so + 0x4e98d3b)
                #6  0x00007f1d7c0ded68 n/a (libcef.so + 0x4eded68)
                #7  0x00007f1d7c0cf1fd n/a (libcef.so + 0x4ecf1fd)
                #8  0x00007f1d7c0deef2 n/a (libcef.so + 0x4edeef2)
                #9  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #10 0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #11 0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14313:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231aecfaf n/a (.zoom + 0x2cecfaf)
                #2  0x00007f1d734a0fd9 _ZN11QMetaObject8activateEP7QObjectiiPPv (libQt5Core.so.5 + 0x2a0fd9)
                #3  0x00007f1d732a3b97 _ZN7QThread7startedENS_14QPrivateSignalE (libQt5Core.so.5 + 0xa3b97)
                #4  0x00007f1d732a614a _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa614a)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14240:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d76de003e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                #2  0x00007f1d76de015f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                #3  0x00007f1d734cc8ff _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2cc8ff)
                #4  0x00007f1d73473daa _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x273daa)
                #5  0x00007f1d732a4c2c _ZN7QThread4execEv (libQt5Core.so.5 + 0xa4c2c)
                #6  0x00007f1d74508825 _ZN17QQmlThreadPrivate3runEv (libQt5Qml.so.5 + 0x308825)
                #7  0x00007f1d732a6163 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa6163)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14226:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d7c10314d n/a (libcef.so + 0x4f0314d)
                #2  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14227:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d7c0fe61d n/a (libcef.so + 0x4efe61d)
                #3  0x00007f1d7d7f7bed n/a (libcef.so + 0x65f7bed)
                #4  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14259:
                #0  0x00007f1d72cd27a5 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xd07a5)
                #1  0x00007f1d72cd6ec3 __nanosleep (libc.so.6 + 0xd4ec3)
                #2  0x00007f1d72d011c4 usleep (libc.so.6 + 0xff1c4)
                #3  0x0000559230585376 n/a (.zoom + 0x1785376)
                #4  0x000055923034da39 n/a (.zoom + 0x154da39)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14250:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231ac3b51 n/a (.zoom + 0x2cc3b51)
                #2  0x0000559231abcd2e n/a (.zoom + 0x2cbcd2e)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14315:
                #0  0x00007f1d72cd27a5 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xd07a5)
                #1  0x00007f1d72cd6ec3 __nanosleep (libc.so.6 + 0xd4ec3)
                #2  0x00007f1d72d011c4 usleep (libc.so.6 + 0xff1c4)
                #3  0x0000559230ad827a n/a (.zoom + 0x1cd827a)
                #4  0x000055923034da39 n/a (.zoom + 0x154da39)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14220:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x00007f1d7c0fe78b n/a (libcef.so + 0x4efe78b)
                #3  0x00007f1d7c0feeb8 n/a (libcef.so + 0x4efeeb8)
                #4  0x00007f1d7c0d629f n/a (libcef.so + 0x4ed629f)
                #5  0x00007f1d7c0d6bd3 n/a (libcef.so + 0x4ed6bd3)
                #6  0x00007f1d7c0d67fd n/a (libcef.so + 0x4ed67fd)
                #7  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14252:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x0000559230373598 n/a (.zoom + 0x1573598)
                #3  0x00005592303620cc n/a (.zoom + 0x15620cc)
                #4  0x00005592303722e3 n/a (.zoom + 0x15722e3)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14311:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d76de003e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                #2  0x00007f1d76de015f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                #3  0x00007f1d734cc8ff _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2cc8ff)
                #4  0x00007f1d73473daa _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x273daa)
                #5  0x00007f1d732a4c2c _ZN7QThread4execEv (libQt5Core.so.5 + 0xa4c2c)
                #6  0x00007f1d732a6163 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa6163)
                #7  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #8  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14251:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c877a8 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x857a8)
                #2  0x0000559230373598 n/a (.zoom + 0x1573598)
                #3  0x000055923035edf9 n/a (.zoom + 0x155edf9)
                #4  0x00005592303722e3 n/a (.zoom + 0x15722e3)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14316:
                #0  0x00007f1d72cd27a5 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xd07a5)
                #1  0x00007f1d72cd6ec3 __nanosleep (libc.so.6 + 0xd4ec3)
                #2  0x00007f1d72d011c4 usleep (libc.so.6 + 0xff1c4)
                #3  0x00005592303ea042 n/a (.zoom + 0x15ea042)
                #4  0x000055923034da39 n/a (.zoom + 0x154da39)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14254:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231acbf5a n/a (.zoom + 0x2ccbf5a)
                #2  0x0000559231abcd2e n/a (.zoom + 0x2cbcd2e)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14222:
                #0  0x00007f1d72d0a2cf epoll_wait (libc.so.6 + 0x1082cf)
                #1  0x00007f1d7c26243d n/a (libcef.so + 0x506243d)
                #2  0x00007f1d7c25fed7 n/a (libcef.so + 0x505fed7)
                #3  0x00007f1d7c11dfdb n/a (libcef.so + 0x4f1dfdb)
                #4  0x00007f1d7c0c6c90 n/a (libcef.so + 0x4ec6c90)
                #5  0x00007f1d7c098d3b n/a (libcef.so + 0x4e98d3b)
                #6  0x00007f1d7c0ded68 n/a (libcef.so + 0x4eded68)
                #7  0x00007f1d7a0a2850 n/a (libcef.so + 0x2ea2850)
                #8  0x00007f1d7c0deef2 n/a (libcef.so + 0x4edeef2)
                #9  0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #10 0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #11 0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14242:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x00007f1d76de003e g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x5703e)
                #2  0x00007f1d76de015f g_main_context_iteration (libglib-2.0.so.0 + 0x5715f)
                #3  0x00007f1d734cc8ff _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2cc8ff)
                #4  0x00007f1d73473daa _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x273daa)
                #5  0x00007f1d732a4c2c _ZN7QThread4execEv (libQt5Core.so.5 + 0xa4c2c)
                #6  0x00007f1d73a15b45 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x15b45)
                #7  0x00007f1d732a6163 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa6163)
                #8  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #9  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14314:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231aecfaf n/a (.zoom + 0x2cecfaf)
                #2  0x00007f1d734a0fd9 _ZN11QMetaObject8activateEP7QObjectiiPPv (libQt5Core.so.5 + 0x2a0fd9)
                #3  0x00007f1d732a3b97 _ZN7QThread7startedENS_14QPrivateSignalE (libQt5Core.so.5 + 0xa3b97)
                #4  0x00007f1d732a614a _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xa614a)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14255:
                #0  0x00007f1d72cfe5d9 __poll (libc.so.6 + 0xfc5d9)
                #1  0x0000559231acbf5a n/a (.zoom + 0x2ccbf5a)
                #2  0x0000559231abcd2e n/a (.zoom + 0x2cbcd2e)
                #3  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #4  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14228:
                #0  0x00007f1d72c84cb5 __futex_abstimed_wait_common (libc.so.6 + 0x82cb5)
                #1  0x00007f1d72c874f2 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x854f2)
                #2  0x00007f1d7c0fe61d n/a (libcef.so + 0x4efe61d)
                #3  0x00007f1d7c0feea1 n/a (libcef.so + 0x4efeea1)
                #4  0x00007f1d7c0feb4f n/a (libcef.so + 0x4efeb4f)
                #5  0x00007f1d7c079b28 n/a (libcef.so + 0x4e79b28)
                #6  0x00007f1d7c0c6c90 n/a (libcef.so + 0x4ec6c90)
                #7  0x00007f1d7c098d3b n/a (libcef.so + 0x4e98d3b)
                #8  0x00007f1d7c0ded68 n/a (libcef.so + 0x4eded68)
                #9  0x00007f1d7c0deef2 n/a (libcef.so + 0x4edeef2)
                #10 0x00007f1d7c10243f n/a (libcef.so + 0x4f0243f)
                #11 0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #12 0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                
                Stack trace of thread 14272:
                #0  0x00007f1d72cd27a5 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xd07a5)
                #1  0x00007f1d72cd6ec3 __nanosleep (libc.so.6 + 0xd4ec3)
                #2  0x00007f1d72d011c4 usleep (libc.so.6 + 0xff1c4)
                #3  0x0000559230c609a2 n/a (.zoom + 0x1e609a2)
                #4  0x000055923034da39 n/a (.zoom + 0x154da39)
                #5  0x00007f1d72c87ff2 start_thread (libc.so.6 + 0x85ff2)
                #6  0x00007f1d72d0abfc __clone3 (libc.so.6 + 0x108bfc)
                ELF object binary architecture: AMD x86-64
```

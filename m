From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freecad: crashes on startup
Date: Tue, 07 Feb 2023 09:05:42 +0000
Message-ID: <215082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215082
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```console
nix build .#freecad
./result/bin/freecad
```
NixOS x86_64-linux

nixpkgs master @ 747927516efcb

### Additional context
```
                Stack trace of thread 3147723:
                #0  0x00007f3ad3da0bc7 __pthread_kill_implementation (libc.so.6 + 0x8abc7)
                #1  0x00007f3ad3d53b46 raise (libc.so.6 + 0x3db46)
                #2  0x00007f3ad3d3e4b5 abort (libc.so.6 + 0x284b5)
                #3  0x00007f3ad4387bcb _ZNK14QMessageLogger5fatalEPKcz (libQt5Core.so.5 + 0x99bcb)
                #4  0x00007f3ad439d806 n/a (libQt5Core.so.5 + 0xaf806)
                #5  0x00007f3ac4f92e9e n/a (libQt5Quick.so.5 + 0x305e9e)
                #6  0x00007f3ac4f92f1f _ZN19QQuickRenderControlC1EP7QObject (libQt5Quick.so.5 + 0x305f1f)
                #7  0x00007f3aadea0c0d n/a (libQt5QuickWidgets.so.5 + 0xdc0d)
                #8  0x00007f3aadf9ef11 n/a (libQt5WebEngineWidgets.so.5 + 0x37f11)
                #9  0x00007f3aadf8ba77 n/a (libQt5WebEngineWidgets.so.5 + 0x24a77)
                #10 0x00007f3aa0b7c60a n/a (libQt5WebEngineCore.so.5 + 0xaa460a)
                #11 0x00007f3aa56b8543 n/a (libQt5WebEngineCore.so.5 + 0x55e0543)
                #12 0x00007f3aa56eed5e n/a (libQt5WebEngineCore.so.5 + 0x5616d5e)
                #13 0x00007f3aa0b6d8aa _ZN15QtWebEngineCore18WebContentsAdapter10initializeEPN7content12SiteInstanceE (libQt5WebEngineCore.so.5 + 0xa958aa)
                #14 0x00007f3aa0b75648 _ZN15QtWebEngineCore18WebContentsAdapter10setContentERK10QByteArrayRK7QStringRK4QUrl (libQt5WebEngineCore.so.5 + 0xa9d648)
                #15 0x00007f3aadf902d9 _ZN14QWebEnginePage7setHtmlERK7QStringRK4QUrl (libQt5WebEngineWidgets.so.5 + 0x292d9)
                #16 0x00007f3a9d046600 _ZN6WebGui13BrowserViewPy7setHtmlERKN2Py5TupleE (WebGui.so + 0x24600)
                #17 0x00007f3a9d04b0c1 _ZN2Py15PythonExtensionIN6WebGui13BrowserViewPyEE27method_varargs_call_handlerEP7_objectS5_ (WebGui.so + 0x290c1)
                #18 0x00007f3ad62bef44 cfunction_call (libpython3.10.so.1.0 + 0x128f44)
                #19 0x00007f3ad6252c84 _PyObject_MakeTpCall (libpython3.10.so.1.0 + 0xbcc84)
                #20 0x00007f3ad6206d75 _PyEval_EvalFrameDefault (libpython3.10.so.1.0 + 0x70d75)
                #21 0x00007f3ad637e27f _PyEval_Vector (libpython3.10.so.1.0 + 0x1e827f)
                #22 0x00007f3ad62bf642 _PyObject_Call_Prepend (libpython3.10.so.1.0 + 0x129642)
                #23 0x00007f3ad630414e slot_tp_init (libpython3.10.so.1.0 + 0x16e14e)
                #24 0x00007f3ad62b51c7 type_call (libpython3.10.so.1.0 + 0x11f1c7)
                #25 0x00007f3ad6252c84 _PyObject_MakeTpCall (libpython3.10.so.1.0 + 0xbcc84)
                #26 0x00007f3ad620542c _PyEval_EvalFrameDefault (libpython3.10.so.1.0 + 0x6f42c)
                #27 0x00007f3ad637e27f _PyEval_Vector (libpython3.10.so.1.0 + 0x1e827f)
                #28 0x00007f3ad62bf642 _PyObject_Call_Prepend (libpython3.10.so.1.0 + 0x129642)
                #29 0x00007f3ad630414e slot_tp_init (libpython3.10.so.1.0 + 0x16e14e)
                #30 0x00007f3ad62b51c7 type_call (libpython3.10.so.1.0 + 0x11f1c7)
                #31 0x00007f3ad6252c84 _PyObject_MakeTpCall (libpython3.10.so.1.0 + 0xbcc84)
                #32 0x00007f3ad620542c _PyEval_EvalFrameDefault (libpython3.10.so.1.0 + 0x6f42c)
                #33 0x00007f3ad637e27f _PyEval_Vector (libpython3.10.so.1.0 + 0x1e827f)
                #34 0x00007f3ad637e8e8 PyEval_EvalCode (libpython3.10.so.1.0 + 0x1e88e8)
                #35 0x00007f3ad6405a8d run_mod (libpython3.10.so.1.0 + 0x26fa8d)
                #36 0x00007f3ad6415b25 PyRun_StringFlags (libpython3.10.so.1.0 + 0x27fb25)
                #37 0x00007f3ad6ae84e8 _ZN4Base20InterpreterSingleton9runStringB5cxx11EPKc (libFreeCADBase.so + 0x18a4e8)
                #38 0x00007f3a9d0a63a0 _ZN8StartGui9Workbench13loadStartPageEv (StartGui.so + 0x1d3a0)
                #39 0x00007f3a9d0a6669 _ZN8StartGui9Workbench9activatedEv (StartGui.so + 0x1d669)
                #40 0x00007f3ad77eb7ae _ZN3Gui11Application17activateWorkbenchEPKc (libFreeCADGui.so + 0x4ed7ae)
                #41 0x00007f3ad77ee458 _ZN3Gui11Application14runApplicationEv (libFreeCADGui.so + 0x4f0458)
                #42 0x0000000000406ccc main (..FreeCAD-wrapped-wrapped + 0x6ccc)
                #43 0x00007f3ad3d3f24e __libc_start_call_main (libc.so.6 + 0x2924e)
                #44 0x00007f3ad3d3f309 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x29309)
                #45 0x0000000000407005 _start (..FreeCAD-wrapped-wrapped + 0x7005)
                
                Stack trace of thread 3147726:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3ad43c9538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                #3  0x00007f3ad43c6985 n/a (libQt5Core.so.5 + 0xd8985)
                #4  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147727:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3ad43c9538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                #3  0x00007f3ad43c6985 n/a (libQt5Core.so.5 + 0xd8985)
                #4  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147873:
                #0  0x00007f3ad3e18759 __poll (libc.so.6 + 0x102759)
                #1  0x00007f3aa55d338a n/a (libQt5WebEngineCore.so.5 + 0x54fb38a)
                #2  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #3  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #4  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147880:
                #0  0x00007f3ad3e25307 epoll_wait (libc.so.6 + 0x10f307)
                #1  0x00007f3ad2faaf66 epoll_dispatch (libevent_core-2.1.so.7 + 0x27f66)
                #2  0x00007f3ad2fa1051 event_base_loop (libevent_core-2.1.so.7 + 0x1e051)
                #3  0x00007f3aa2d006a8 n/a (libQt5WebEngineCore.so.5 + 0x2c286a8)
                #4  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #5  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #6  0x00007f3aa2cc246d n/a (libQt5WebEngineCore.so.5 + 0x2bea46d)
                #7  0x00007f3aa2cd2348 n/a (libQt5WebEngineCore.so.5 + 0x2bfa348)
                #8  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #9  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #10 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147885:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147724:
                #0  0x00007f3ad3e18759 __poll (libc.so.6 + 0x102759)
                #1  0x00007f3ad0471c26 g_main_context_iterate.constprop.0 (libglib-2.0.so.0 + 0x58c26)
                #2  0x00007f3ad0471d3f g_main_context_iteration (libglib-2.0.so.0 + 0x58d3f)
                #3  0x00007f3ad460fec4 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x321ec4)
                #4  0x00007f3ad45b667b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x2c867b)
                #5  0x00007f3ad43c222b _ZN7QThread4execEv (libQt5Core.so.5 + 0xd422b)
                #6  0x00007f3ace3de4f7 n/a (libQt5DBus.so.5 + 0x194f7)
                #7  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147887:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147879:
                #0  0x00007f3ad3defa27 wait4 (libc.so.6 + 0xd9a27)
                #1  0x00007f3aa2cecf37 n/a (libQt5WebEngineCore.so.5 + 0x2c14f37)
                #2  0x00007f3aa2ce9860 n/a (libQt5WebEngineCore.so.5 + 0x2c11860)
                #3  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #4  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #5  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147895:
                #0  0x00007f3ad3e1df5b __mprotect (libc.so.6 + 0x107f5b)
                #1  0x00007f3ad3dad26f sysmalloc (libc.so.6 + 0x9726f)
                #2  0x00007f3ad3dae426 _int_malloc (libc.so.6 + 0x98426)
                #3  0x00007f3ad3daed27 __libc_malloc (libc.so.6 + 0x98d27)
                #4  0x00007f3aa3297726 n/a (libQt5WebEngineCore.so.5 + 0x31bf726)
                #5  0x00007f3aa3286389 n/a (libQt5WebEngineCore.so.5 + 0x31ae389)
                #6  0x00007f3aa32888a8 n/a (libQt5WebEngineCore.so.5 + 0x31b08a8)
                #7  0x00007f3aa3266816 n/a (libQt5WebEngineCore.so.5 + 0x318e816)
                #8  0x00007f3aa32648cf n/a (libQt5WebEngineCore.so.5 + 0x318c8cf)
                #9  0x00007f3aa5e1b312 n/a (libQt5WebEngineCore.so.5 + 0x5d43312)
                #10 0x00007f3aa5e1b5ba n/a (libQt5WebEngineCore.so.5 + 0x5d435ba)
                #11 0x00007f3aa3b8f372 n/a (libQt5WebEngineCore.so.5 + 0x3ab7372)
                #12 0x00007f3aa3b91492 n/a (libQt5WebEngineCore.so.5 + 0x3ab9492)
                #13 0x00007f3aa3b918c0 n/a (libQt5WebEngineCore.so.5 + 0x3ab98c0)
                #14 0x00007f3aa0e53be6 n/a (libQt5WebEngineCore.so.5 + 0xd7bbe6)
                #15 0x00007f3aa34af9eb n/a (libQt5WebEngineCore.so.5 + 0x33d79eb)
                #16 0x00007f3aa34b46fb n/a (libQt5WebEngineCore.so.5 + 0x33dc6fb)
                #17 0x00007f3aa34b7365 n/a (libQt5WebEngineCore.so.5 + 0x33df365)
                #18 0x00007f3aa34acc05 n/a (libQt5WebEngineCore.so.5 + 0x33d4c05)
                #19 0x00007f3aa34ad0de n/a (libQt5WebEngineCore.so.5 + 0x33d50de)
                #20 0x00007f3aa2c9fa87 n/a (libQt5WebEngineCore.so.5 + 0x2bc7a87)
                #21 0x00007f3aa2cb53f2 n/a (libQt5WebEngineCore.so.5 + 0x2bdd3f2)
                #22 0x00007f3aa2cb585c n/a (libQt5WebEngineCore.so.5 + 0x2bdd85c)
                #23 0x00007f3aa2d00561 n/a (libQt5WebEngineCore.so.5 + 0x2c28561)
                #24 0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #25 0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #26 0x00007f3aa2cd220a n/a (libQt5WebEngineCore.so.5 + 0x2bfa20a)
                #27 0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #28 0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #29 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147892:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2c64f5b n/a (libQt5WebEngineCore.so.5 + 0x2b8cf5b)
                #5  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #6  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #7  0x00007f3aa2cd220a n/a (libQt5WebEngineCore.so.5 + 0x2bfa20a)
                #8  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #9  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #10 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147881:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147725:
                #0  0x00007f3ad3e18759 __poll (libc.so.6 + 0x102759)
                #1  0x00007f3acf225d12 _xcb_conn_wait (libxcb.so.1 + 0xdd12)
                #2  0x00007f3acf22806a xcb_wait_for_event (libxcb.so.1 + 0x1006a)
                #3  0x00007f3ace50cb40 n/a (libQt5XcbQpa.so.5 + 0x69b40)
                #4  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147883:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147888:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147728:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3ad43c9538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                #3  0x00007f3ad43c6985 n/a (libQt5Core.so.5 + 0xd8985)
                #4  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147884:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc681d n/a (libQt5WebEngineCore.so.5 + 0x2bee81d)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147889:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                #2  0x00007f3aa2cedc37 n/a (libQt5WebEngineCore.so.5 + 0x2c15c37)
                #3  0x00007f3aa389b618 n/a (libQt5WebEngineCore.so.5 + 0x37c3618)
                #4  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147729:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3ad43c9538 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt5Core.so.5 + 0xdb538)
                #3  0x00007f3ad43c6985 n/a (libQt5Core.so.5 + 0xd8985)
                #4  0x00007f3ad43c3541 n/a (libQt5Core.so.5 + 0xd5541)
                #5  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #6  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147890:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e524 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x88524)
                #2  0x00007f3aa2cedd96 n/a (libQt5WebEngineCore.so.5 + 0x2c15d96)
                #3  0x00007f3aa2cee73f n/a (libQt5WebEngineCore.so.5 + 0x2c1673f)
                #4  0x00007f3aa2cc2712 n/a (libQt5WebEngineCore.so.5 + 0x2bea712)
                #5  0x00007f3aa2cc65ca n/a (libQt5WebEngineCore.so.5 + 0x2bee5ca)
                #6  0x00007f3aa2cc6d0d n/a (libQt5WebEngineCore.so.5 + 0x2beed0d)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147886:
                #0  0x00007f3ad3e1aff9 __select (libc.so.6 + 0x104ff9)
                #1  0x00007f3aa2cf3bd5 n/a (libQt5WebEngineCore.so.5 + 0x2c1bbd5)
                #2  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #3  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #4  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147891:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                #2  0x00007f3aa2cedc37 n/a (libQt5WebEngineCore.so.5 + 0x2c15c37)
                #3  0x00007f3aa2cee77c n/a (libQt5WebEngineCore.so.5 + 0x2c1677c)
                #4  0x00007f3aa2ceea4f n/a (libQt5WebEngineCore.so.5 + 0x2c16a4f)
                #5  0x00007f3aa2c64f65 n/a (libQt5WebEngineCore.so.5 + 0x2b8cf65)
                #6  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #7  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #8  0x00007f3aa2cd220a n/a (libQt5WebEngineCore.so.5 + 0x2bfa20a)
                #9  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #10 0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #11 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147882:
                #0  0x00007f3ad3e25307 epoll_wait (libc.so.6 + 0x10f307)
                #1  0x00007f3ad2faaf66 epoll_dispatch (libevent_core-2.1.so.7 + 0x27f66)
                #2  0x00007f3ad2fa1051 event_base_loop (libevent_core-2.1.so.7 + 0x1e051)
                #3  0x00007f3aa2d006d7 n/a (libQt5WebEngineCore.so.5 + 0x2c286d7)
                #4  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #5  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #6  0x00007f3aa542287a n/a (libQt5WebEngineCore.so.5 + 0x534a87a)
                #7  0x00007f3aa2cd2348 n/a (libQt5WebEngineCore.so.5 + 0x2bfa348)
                #8  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #9  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #10 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147893:
                #0  0x00007f3ad3e25307 epoll_wait (libc.so.6 + 0x10f307)
                #1  0x00007f3ad2faaf66 epoll_dispatch (libevent_core-2.1.so.7 + 0x27f66)
                #2  0x00007f3ad2fa1051 event_base_loop (libevent_core-2.1.so.7 + 0x1e051)
                #3  0x00007f3aa2d006d7 n/a (libQt5WebEngineCore.so.5 + 0x2c286d7)
                #4  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #5  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #6  0x00007f3aa2cd220a n/a (libQt5WebEngineCore.so.5 + 0x2bfa20a)
                #7  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #8  0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #9  0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                
                Stack trace of thread 3147894:
                #0  0x00007f3ad3d9b7d5 __futex_abstimed_wait_common (libc.so.6 + 0x857d5)
                #1  0x00007f3ad3d9e202 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x88202)
                #2  0x00007f3aa2cedc37 n/a (libQt5WebEngineCore.so.5 + 0x2c15c37)
                #3  0x00007f3aa2cee77c n/a (libQt5WebEngineCore.so.5 + 0x2c1677c)
                #4  0x00007f3aa2ceea4f n/a (libQt5WebEngineCore.so.5 + 0x2c16a4f)
                #5  0x00007f3aa2c64f65 n/a (libQt5WebEngineCore.so.5 + 0x2b8cf65)
                #6  0x00007f3aa2cb2c35 n/a (libQt5WebEngineCore.so.5 + 0x2bdac35)
                #7  0x00007f3aa2c8a956 n/a (libQt5WebEngineCore.so.5 + 0x2bb2956)
                #8  0x00007f3aa2cd220a n/a (libQt5WebEngineCore.so.5 + 0x2bfa20a)
                #9  0x00007f3aa2cf0b6b n/a (libQt5WebEngineCore.so.5 + 0x2c18b6b)
                #10 0x00007f3ad3d9ee86 start_thread (libc.so.6 + 0x88e86)
                #11 0x00007f3ad3e25d30 __clone3 (libc.so.6 + 0x10fd30)
                ELF object binary architecture: AMD x86-64

```
### Notify maintainers

@viric @gebner @AndersonTorres

### Metadata
```console
 - system: `0`
 - host os: `Linux 5.4.230, NixOS, 22.11 (Raccoon), 22.11.20230130.f413457`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `""`
 - channels(user): `""`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215082

From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: crashes on startup
Date: Thu, 09 Feb 2023 20:45:24 +0000
Message-ID: <215082.c1424808782@nixpkgs.nixlore.dev>
In-Reply-To: <215082@nixpkgs.nixlore.dev>
References: <215082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215082#issuecomment-1424808782
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried with a debug build of QT.
```
FreeCAD 0.20.2, Libs: 0.20.2RUnknown
© Juergen Riegel, Werner Mayer, Yorik van Havre and others 2001-2022
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.
FreeCAD wouldn't be possible without FreeCAD community.
  #####                 ####  ###   ####  
  #                    #      # #   #   # 
  #     ##  #### ####  #     #   #  #   # 
  ####  # # #  # #  #  #     #####  #   # 
  #     #   #### ####  #    #     # #   # 
  #     #   #    #     #    #     # #   #  ##  ##  ##
  #     #   #### ####   ### #     # ####   ##  ##  ##

[New Thread 0x7fffeb6f3640 (LWP 658276)]
[New Thread 0x7fffeaef2640 (LWP 658277)]
[New Thread 0x7fffdbfff640 (LWP 658278)]
[New Thread 0x7fffd77fe640 (LWP 658279)]
[New Thread 0x7fffdb7fe640 (LWP 658280)]
[New Thread 0x7fffdaffd640 (LWP 658281)]
[Detaching after vfork from child process 658282]
[Detaching after vfork from child process 658283]
Accelerator conflict between Std_ViewFullscreen (F11) and Std_MacroStepInto (F11)
Accelerator conflict between Std_MacroStepInto (F11) and Std_ViewFullscreen (F11)
[New Thread 0x7fffc551a640 (LWP 658285)]
[Detaching after fork from child process 658286]
[Detaching after fork from child process 658287]
[Detaching after fork from child process 658288]
[New Thread 0x7fffc4d19640 (LWP 658320)]
[New Thread 0x7fffb80d7640 (LWP 658321)]
[New Thread 0x7fffb78d6640 (LWP 658322)]
[New Thread 0x7fffb70d5640 (LWP 658323)]
[New Thread 0x7fffb5b1f640 (LWP 658324)]
[New Thread 0x7fff9ffff640 (LWP 658325)]
[New Thread 0x7fff9f7fe640 (LWP 658326)]
[New Thread 0x7fff9effd640 (LWP 658327)]
[New Thread 0x7fff9e7fc640 (LWP 658328)]
[New Thread 0x7fff9dffb640 (LWP 658329)]
[New Thread 0x7fff9d7fa640 (LWP 658330)]
[New Thread 0x7fff9cff9640 (LWP 658331)]
[New Thread 0x7fff7ffff640 (LWP 658332)]
[New Thread 0x7fff7f7fe640 (LWP 658333)]
[New Thread 0x7fff7effd640 (LWP 658334)]
Cannot mix incompatible Qt library (5.15.7) with this library (5.15.8)

Thread 1 "..FreeCAD-wrapp" received signal SIGABRT, Aborted.
0x00007ffff13a7bc7 in __pthread_kill_implementation () from /nix/store/c35hf8g5b9vksadym9dbjrd6p2y11m8h-glibc-2.35-224/lib/libc.so.6
(gdb) bt
#0  0x00007ffff13a7bc7 in __pthread_kill_implementation () from /nix/store/c35hf8g5b9vksadym9dbjrd6p2y11m8h-glibc-2.35-224/lib/libc.so.6
#1  0x00007ffff135ab46 in raise () from /nix/store/c35hf8g5b9vksadym9dbjrd6p2y11m8h-glibc-2.35-224/lib/libc.so.6
#2  0x00007ffff13454b5 in abort () from /nix/store/c35hf8g5b9vksadym9dbjrd6p2y11m8h-glibc-2.35-224/lib/libc.so.6
#3  0x00007ffff67a3f17 in messageHandler (type=QtFatalMsg, context=..., msg=...) at /build/source/src/Gui/Application.cpp:1707
#4  0x00007ffff19e471b in qt_message_print (msgType=msgType@entry=QtFatalMsg, context=..., message=...) at global/qlogging.cpp:1843
#5  0x00007ffff19e49bb in qt_message(QtMsgType, const QMessageLogContext &, const char *, typedef __va_list_tag __va_list_tag *) (msgType=msgType@entry=QtFatalMsg, context=..., 
    msg=msg@entry=0x7ffff1ddd500 "Cannot mix incompatible Qt library (%d.%d.%d) with this library (%d.%d.%d)", ap=ap@entry=0x7fffffff4cd0) at global/qlogging.cpp:378
#6  0x00007ffff19e4fb3 in QMessageLogger::fatal (this=this@entry=0x7fffffff4dd0, msg=msg@entry=0x7ffff1ddd500 "Cannot mix incompatible Qt library (%d.%d.%d) with this library (%d.%d.%d)")
    at global/qlogging.cpp:890
#7  0x00007ffff1c1c1fd in QObjectPrivate::checkForIncompatibleLibraryVersion (version=<optimized out>, this=<optimized out>) at kernel/qobject_p.h:438
#8  QObjectPrivate::QObjectPrivate (this=<optimized out>, version=<optimized out>) at kernel/qobject.cpp:191
#9  0x00007fffe9636e9e in ?? () from /nix/store/xbj03rh5zv7nqmh6k8ri4l3z229l95fi-qtdeclarative-5.15.7/lib/libQt5Quick.so.5
#10 0x00007fffe9636f1f in QQuickRenderControl::QQuickRenderControl(QObject*) () from /nix/store/xbj03rh5zv7nqmh6k8ri4l3z229l95fi-qtdeclarative-5.15.7/lib/libQt5Quick.so.5
#11 0x00007fffe3f1bc0d in ?? () from /nix/store/imhm8j8j4yzg4y09scwmsa2bh46ys301-qtdeclarative-5.15.8/lib/libQt5QuickWidgets.so.5
#12 0x00007fffe00d9f11 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineWidgets.so.5
#13 0x00007fffe00c6a77 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineWidgets.so.5
#14 0x00007fffb8b7c60a in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#15 0x0000000000000013 in ?? ()
#16 0x00007fffb8b7c5c0 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#17 0x000000000261a280 in ?? ()
#18 0x0000000002424920 in ?? ()
#19 0x00007fffffff4ff0 in ?? ()
#20 0x00007fffbd6b8543 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#21 0x00007fffffff4fc0 in ?? ()
#22 0x00007fffbad03dca in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#23 0x000000000000005e in ?? ()
#24 0x00007fffbad19040 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#25 0x4676fa6fa1472092 in ?? ()
#26 0x00000000fffffffe in ?? ()
#27 0x00007fffbf911a47 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#28 0x00007fffbff6ba08 in ?? () from /nix/store/0hajf5cxbgvqpjfvan1q85pr4p78mv9g-qtwebengine-5.15.11/lib/libQt5WebEngineCore.so.5
#29 0x0000000000000000 in ?? ()

```

From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: 9.0.3 -> 9.1.0 (to fix build)
Date: Mon, 25 Apr 2022 06:38:01 +0000
Message-ID: <170119.c1108134145@nixpkgs.nixlore.dev>
In-Reply-To: <170119@nixpkgs.nixlore.dev>
References: <170119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170119#issuecomment-1108134145
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took a while to build, but here we are:

Fail log for vtkqvtk
```
error: builder for '/nix/store/ig44hfbbwy8nf4p5l62wzhm4sch4pbq4-vtk-qvtk-9.1.0.drv' failed with exit code 2;
last 10 log lines:
[100%] Building CXX object GUISupport/QtQuick/qml/CMakeFiles/qmlvtkplugin.dir/QQmlVTKPlugin.cxx.o
[100%] Linking CXX shared module ../../../lib/qml/VTK.9.1/libqmlvtkplugin.so
Generating qmltypes file using qmlplugindump
Could not find the Qt platform plugin "minimal" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

make[2]: *** [GUISupport/QtQuick/qml/CMakeFiles/qmlvtkplugin.dir/build.make:150: lib/qml/VTK.9.1/libqmlvtkplugin.so] Aborted (core dumped)
make[2]: *** Deleting file 'lib/qml/VTK.9.1/libqmlvtkplugin.so'
make[1]: *** [CMakeFiles/Makefile2:11476: GUISupport/QtQuick/qml/CMakeFiles/qmlvtkplugin.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
For full logs, run 'nix log /nix/store/ig44hfbbwy8nf4p5l62wzhm4sch4pbq4-vtk-qvtk-9.1.0.drv'.
```
Result of `nixpkgs-review pr 170119` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vtk_9_withQt5

  2 packages built:

- f3d
- vtk_9

I tried running bin/f3d, but it aborts with `Aborted (core dumped)`. Rerunning in valgrind gives the log below. Not sure why it's broken for me.

Valgrind log
```
==3573368== Memcheck, a memory error detector
==3573368== Copyright (C) 2002-2017, and GNU GPL'd, by Julian Seward et al.
==3573368== Using Valgrind-3.18.1 and LibVEX; rerun with -h for copyright info
==3573368== Command: ./results/f3d/bin/f3d
==3573368== 
==3573368== 
==3573368== Process terminating with default action of signal 6 (SIGABRT): dumping core
==3573368==    at 0x8FF3ADF: __pthread_kill_implementation (in /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6)
==3573368==    by 0x8FA9061: raise (in /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6)
==3573368==    by 0x8F9445B: abort (in /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/libc.so.6)
==3573368==    by 0x58BDA65: vtkXOpenGLRenderWindow::CreateAWindow() (in /nix/store/afzxnwc8nb272wzsk82w555vr7j1m1iz-vtk-9.1.0/lib/libvtkRenderingOpenGL2-9.1.so.9.1.0)
==3573368==    by 0x58B9F92: vtkXOpenGLRenderWindow::WindowInitialize() (in /nix/store/afzxnwc8nb272wzsk82w555vr7j1m1iz-vtk-9.1.0/lib/libvtkRenderingOpenGL2-9.1.so.9.1.0)
==3573368==    by 0x58BEFF5: vtkXOpenGLRenderWindow::Start() (in /nix/store/afzxnwc8nb272wzsk82w555vr7j1m1iz-vtk-9.1.0/lib/libvtkRenderingOpenGL2-9.1.so.9.1.0)
==3573368==    by 0x5955504: vtkXRenderWindowInteractor::Initialize() (in /nix/store/afzxnwc8nb272wzsk82w555vr7j1m1iz-vtk-9.1.0/lib/libvtkRenderingUI-9.1.so.9.1.0)
==3573368==    by 0x48DB504: F3DLoader::Start(int, char**, vtkImageData*) (in /nix/store/nmmx451kg8z0imknm4cyynrl6a84j8h5-f3d-1.2.1/lib/libf3d.so)
==3573368==    by 0x402246: main (in /nix/store/nmmx451kg8z0imknm4cyynrl6a84j8h5-f3d-1.2.1/bin/f3d)
```

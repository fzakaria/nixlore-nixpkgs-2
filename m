From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ParaView from 5.6.3 -> 5.8.0
Date: Sat, 06 Jun 2020 11:11:42 +0000
Message-ID: <89167.c640040929@nixpkgs.nixlore.dev>
In-Reply-To: <89167@nixpkgs.nixlore.dev>
References: <89167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89167#issuecomment-640040929
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment I'm stuck at this one in `buildPhase`:
```[8633/20601] Building CXX object VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/QVTKRenderWindowAdapter.cxx.oKInitImpl.cxx.oKhonInitImpl.cxx.othonInitImpl.cxx.o
FAILED: VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/QVTKRenderWindowAdapter.cxx.o
/nix/store/fb30zc52va0g99q8qgv7kx4ngq163pii-gcc-wrapper-9.3.0/bin/g++  -DGUISupportQt_EXPORTS -DQT_CORE_LIB -DQT_GUI_LIB -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_X11EXTRAS_LIB -DvtkRenderingCore_AUTOINIT_INCLUDE=\"/build/ParaView-v5.8.0/build/CMakeFiles/vtkModuleAutoInit_be7301261a49b13d6a9b1d9e110eacd8.h\" -IVTK/GUISupport/Qt/GUISupportQt_autogen/include -IVTK/GUISupport/Qt -I../VTK/GUISupport/Qt -IVTK/Common/Core -I../VTK/Common/Core -IVTK/Rendering/Core -I../VTK/Rendering/Core -IVTK/Common/DataModel -I../VTK/Common/DataModel -IVTK/Common/Math -I../VTK/Common/Math -IVTK/Common/Transforms -I../VTK/Common/Transforms -IVTK/Common/ExecutionModel -I../VTK/Common/ExecutionModel -IVTK/Filters/Core -I../VTK/Filters/Core -IVTK/Common/Misc -I../VTK/Common/Misc -IVTK/Rendering/OpenGL2 -I../VTK/Rendering/OpenGL2 -IVTK/ThirdParty/glew/vtkglew -I../VTK/ThirdParty/glew/vtkglew -IVTK/Interaction/Widgets -I../VTK/Interaction/Widgets -IVTK/Filters/General -I../VTK/Filters/General -IVTK/Filters/Sources -I../VTK/Filters/Sources -IVTK/Filters/Extraction -I../VTK/Filters/Extraction -IVTK/Interaction/Style -I../VTK/Interaction/Style -isystem VTK/Utilities/KWIML -isystem ../VTK/Utilities/KWIML -isystem VTK/Utilities/KWSys -isystem ../VTK/Utilities/KWSys -isystem VTK/ThirdParty/glew -isystem ../VTK/ThirdParty/glew -isystem /nix/store/lfl0lx756snk35912qd8hwsfr8vz2cl0-qtbase-5.12.7-dev/include/QtWidgets -isystem /nix/store/lfl0lx756snk35912qd8hwsfr8vz2cl0-qtbase-5.12.7-dev/include/QtGui -isystem /nix/store/lfl0lx756snk35912qd8hwsfr8vz2cl0-qtbase-5.12.7-dev/include/QtCore -isystem /nix/store/lfl0lx756snk35912qd8hwsfr8vz2cl0-qtbase-5.12.7-dev/./mkspecs/linux-g++ -isystem /nix/store/xpyhp53p3k7gg60zz5lzp2by2zafs27h-qtx11extras-5.12.7-dev/include/QtX11Extras "-DH5_USE_110_API"  -O3 -DNDEBUG -fPIC -fvisibility=hidden -fvisibility-inlines-hidden   -fPIC -std=c++11 -MD -MT VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/QVTKRenderWindowAdapter.cxx.o -MF VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/QVTKRenderWindowAdapter.cxx.o.d -o VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/QVTKRenderWindowAdapter.cxx.o -c ../VTK/GUISupport/Qt/QVTKRenderWindowAdapter.cxx
In file included from ../VTK/GUISupport/Qt/QVTKRenderWindowAdapter.cxx:20:
../VTK/GUISupport/Qt/QVTKRenderWindowAdapter.cxx: In member function 'void QVTKRenderWindowAdapter::QVTKInternals::paint()':
../VTK/Common/Core/vtkLogger.h:487:69: error: format not a string literal and no format arguments [-Werror=format-security]
  487 |     : vtkLogger::LogScopeRAII(level, __FILE__, __LINE__, __VA_ARGS__)
      |                                                                     ^
../VTK/Common/Core/vtkLogger.h:490:3: note: in expansion of macro 'vtkVLogScopeF'
  490 |   vtkVLogScopeF(vtkLogger::VERBOSITY_##verbosity_name, __VA_ARGS__)
      |   ^~~~~~~~~~~~~
../VTK/Common/Core/vtkLogger.h:492:45: note: in expansion of macro 'vtkLogScopeF'
  492 | #define vtkLogScopeFunction(verbosity_name) vtkLogScopeF(verbosity_name, __func__)
      |                                             ^~~~~~~~~~~~
../VTK/GUISupport/Qt/QVTKRenderWindowAdapter.cxx:273:5: note: in expansion of macro 'vtkLogScopeFunction'
  273 |     vtkLogScopeFunction(TRACE);
      |     ^~~~~~~~~~~~~~~~~~~
cc1plus: some warnings being treated as errors
[8640/20601] Building CXX object VTK/GUISupport/Qt/CMakeFiles/GUISupportQt.dir/vtkQtTableModelAdapter.cxx.oer.cxx.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/s01c494vlp52anzp0rc7yqrwmmim81q7-paraview-5.8.0.drv' failed with exit code 1
error: build of '/nix/store/s01c494vlp52anzp0rc7yqrwmmim81q7-paraview-5.8.0.drv' failed
```

Reading that message I would assume the builder sets [-Werror=format-security] and VTK doesn't respect format security in that particular class.

@veprbl Your suggestion worked perfectly fine :+1: 

I tested the build with the most minimal dependency tree possible for ParaView. Only if I disable the Qt-GUI option the build finishes.

I found the exact same error on an issue targeting fedora: https://gitlab.kitware.com/vtk/vtk/-/issues/17776

It seems like my next step should be to introduce the provided patch to my build.

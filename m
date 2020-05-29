From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ParaView from 5.6.3 -> 5.8.0
Date: Fri, 29 May 2020 13:10:36 +0000
Message-ID: <89167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89167
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
3D Data analysis and visualization application

**Metadata**

* homepage URL: https://www.paraview.org/
* source URL: https://paraview.org/files/v5.8/ParaView-v5.8.0.tar.gz
* license: bsd
* platforms: linux

https://github.com/Kitware/ParaView/blob/master/Documentation/dev/build.md

I already found some changes for the new build:
- ninja is now used over cmake
- python3 is the default
- some cmake flags have changed in syntax
I tried with these:
```
    "-GNinja"
    "-DCMAKE_BUILD_TYPE=Release"
    "-DPARAVIEW_USE_PYTHON=ON"
    "-DPARAVIEW_USE_MPI=ON"
    "-DVTK_SMP_IMPLEMENTATION_TYPE=TBB"
    "-DPARAVIEW_INSTALL_DEVELOPMENT_FILES=ON"
    "-DCMAKE_BUILD_TYPE=Release"
    "-DCMAKE_INSTALL_PREFIX=$out"       
```                
My tests fail in the configurePhase with:
```
CMake Error at VTK/CMake/vtkModule.cmake:1823 (message):
  The `ARCHIVE_DESTINATION` must not be an absolute path.  Use
  `CMAKE_INSTALL_PREFIX` to keep everything in a single installation prefix.
Call Stack (most recent call first):
  VTK/CMake/vtkModule.cmake:2297 (_vtk_module_check_destinations)
  CMakeLists.txt:483 (vtk_module_build)
```
I think patching of $CMAKE_INSTALL_LIBDIR is necessary to have a relative path there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89167

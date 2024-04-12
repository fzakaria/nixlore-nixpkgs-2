From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: mark as broken on darwin
Date: Fri, 12 Apr 2024 14:43:53 +0000
Message-ID: <212936.c2051898074@nixpkgs.nixlore.dev>
In-Reply-To: <212936@nixpkgs.nixlore.dev>
References: <212936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212936#issuecomment-2051898074
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evils Not the same failure wegank described, but I tried to build this on x86_64-darwin today in the course of trying to build kikit and it produced this failure:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/9b1s06dw5fbbh4iqxdbqc5raq48lfc6c-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/kvh0r88n70a7k0vql7z1f9yn6rfbrkwb-writable.patch
patching file kicad/kicad_manager_frame.cpp
Hunk #1 succeeded at 646 (offset 8 lines).
patching file kicad/project_template.cpp
applying patch /nix/store/0hwxsg2b335d4jkmnx9hn058aqw21p7x-runtime_stock_data_path.patch
patching file common/paths.cpp
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/share/doc/kicad -DCMAKE_INSTALL_INFODIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/76hcbxlmg4dp6il9vbi1d2a0aqywygjm-cctools-binutils-darwin-16.0.6-973.0.1/bin/strip -DCMAKE_RANLIB=/nix/store/4mlkc25c87bl6yr4dvdklx2dy5nfj1fv-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/4mlkc25c87bl6yr4dvdklx2dy5nfj1fv-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9 -DKICAD_USE_EGL=ON -DOCC_INCLUDE_DIR=/nix/store/vpy88rx745bjf9dpxgrjxdqpjg1rdsdg-opencascade-occt-7.6.2/include/opencascade -DCMAKE_CTEST_ARGUMENTS='--exclude-regex;qa_eeschema' -DKICAD_SPICE=OFF -DKICAD_BUILD_I18N=ON 
[0mCMake Deprecation Warning at CMakeLists.txt:31 (cmake_policy):
  The OLD behavior for policy CMP0113 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[0m
-- The C compiler identification is Clang 16.0.6
-- The CXX compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/4mlkc25c87bl6yr4dvdklx2dy5nfj1fv-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/4mlkc25c87bl6yr4dvdklx2dy5nfj1fv-clang-wrapper-16.0.6/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- KiCad install dir: </nix/store/8laajmxls964ab91fc6q2aa71nflqm2p-kicad-base-7.0.9>
-- Looking for malloc.h
-- Looking for malloc.h - not found
-- Looking for iso646.h
-- Looking for iso646.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for strcasecmp
-- Looking for strcasecmp - found
-- Looking for strncasecmp
-- Looking for strncasecmp - found
-- Looking for strtok_r
-- Looking for strtok_r - found
-- Looking for malloc
-- Looking for malloc - found
-- Looking for math.h
-- Looking for math.h - found
-- Looking for C++ include cmath
-- Looking for C++ include cmath - found
-- Looking for asinh
-- Looking for asinh - not found
-- Looking for acosh
-- Looking for acosh - not found
-- Looking for atanh
-- Looking for atanh - not found
-- Performing Test HAVE_CMATH_ISINF
-- Performing Test HAVE_CMATH_ISINF - Success
-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - not found
-- Looking for gettimeofday
-- Looking for gettimeofday - found
-- Looking for getc_unlocked
-- Looking for getc_unlocked - found
-- Performing Test COMPILER_SUPPORTS_WSUGGEST_OVERRIDE
-- Performing Test COMPILER_SUPPORTS_WSUGGEST_OVERRIDE - Success
-- Enabling warning -Wsuggest-override
-- Performing Test COMPILER_SUPPORTS_WINCONSISTENT_MISSING_OVERRIDE
-- Performing Test COMPILER_SUPPORTS_WINCONSISTENT_MISSING_OVERRIDE - Success
-- Enabling warning -Winconsistent-missing-override
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_BRANCHES
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_BRANCHES - Failed
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_COND
-- Performing Test COMPILER_SUPPORTS_WDUPLICATED_COND - Failed
-- Performing Test COMPILER_SUPPORTS_WVLA
-- Performing Test COMPILER_SUPPORTS_WVLA - Success
-- Enabling error for -Wvla
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FALLTHROUGH
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FALLTHROUGH - Success
-- Enabling warning -Wimplicit-fallthrough
-- Performing Test COMPILER_SUPPORTS_WRETURN_TYPE
-- Performing Test COMPILER_SUPPORTS_WRETURN_TYPE - Success
-- Enabling error for -Wreturn-type
-- Performing Test COMPILER_SUPPORTS_WSHADOW
-- Performing Test COMPILER_SUPPORTS_WSHADOW - Success
-- Enabling warning -Wshadow
-- Performing Test COMPILER_SUPPORTS_WSIGN
-- Performing Test COMPILER_SUPPORTS_WSIGN - Success
-- Enabling warning -Wsign-compare
-- Performing Test COMPILER_SUPPORTS_WMISSING_INIT
-- Performing Test COMPILER_SUPPORTS_WMISSING_INIT - Success
-- Enabling warning -Wmissing-field-initializers
-- Performing Test COMPILER_SUPPORTS_WEMPTY_BODY
-- Performing Test COMPILER_SUPPORTS_WEMPTY_BODY - Success
-- Enabling warning -Wempty-body
-- Performing Test COMPILER_SUPPORTS_WREORDER
-- Performing Test COMPILER_SUPPORTS_WREORDER - Success
-- Enabling warning -Wreorder
-- Performing Test COMPILER_SUPPORTS_WMISMATCHED_TAGS
-- Performing Test COMPILER_SUPPORTS_WMISMATCHED_TAGS - Success
-- Enabling warning -Wmismatched-tags
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FLOAT_CONVERSION
-- Performing Test COMPILER_SUPPORTS_WIMPLICIT_FLOAT_CONVERSION - Success
-- Performing Test COMPILER_SUPPORTS_WPSABI
-- Performing Test COMPILER_SUPPORTS_WPSABI - Success
-- Disabling warning -Wpsabi
-- Ignoring KICAD_USE_EGL since not on Linux
-- Found Gettext: /nix/store/j05iymjm1dck6r4538w5w16z8g30v5h1-gettext-0.21.1/bin/msgmerge (found version "0.21.1") 
-- Found OpenGL: /nix/store/524vlgs3wkxxmna124z3vrips4rf58iq-apple-framework-OpenGL/Library/Frameworks/OpenGL.framework   
-- Found GLEW: /nix/store/h7r06rqydvm864yvrirz9f8rc19vykhh-glew-2.2.0-dev/include  
-- Check for installed GLEW -- found
-- Found GLM: /nix/store/n1i6md8pzr6wwhc9h89lrgmdmggv4d26-glm-0.9.9.8/include (found suitable version "0.9.9.8", minimum required is "0.9.8") 
-- Found ZLIB: /nix/store/v5842g03abz6m1rlmsqz2vpy64pb5iis-zlib-1.3/lib/libz.dylib (found version "1.3")  
-- Check for installed ZLIB -- found
-- Found CURL: /nix/store/2ri1h8spgcjqb09z8y12xc3s15bv1zis-curl-8.4.0/lib/libcurl.dylib (found version "8.4.0")  
-- Found PkgConfig: /nix/store/vw3z1mb6q13nj9vyxnlkas0l42r65nk5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Checking for module 'cairo'
--   Found cairo, version 1.18.0
-- Found Cairo: /nix/store/05zwvlmbvi46y77ska6b02df9r48vw2i-cairo-1.18.0/lib/libcairo.dylib (found suitable version "1.18.0", minimum required is "1.12") 
-- Checking for module 'pixman-1'
--   Found pixman-1, version 0.42.2
-- Found Pixman: /nix/store/crhrmvp66wz22z0h07zznaa06agd33mn-pixman-0.42.2/lib/libpixman-1.dylib (found suitable version "0.42.2", minimum required is "0.30") 
-- Found Boost: /nix/store/d9yzgan7a2wza5s4qwmzwayc33d1rn5d-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found suitable version "1.81.0", minimum required is "1.71.0")  
-- Found Freetype: /nix/store/3php4599f0sy6ws6xfvcwy2an8x4khzk-freetype-2.13.2/lib/libfreetype.dylib (found version "2.13.2") 
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Found the following HarfBuzz libraries:
--  HarfBuzz (required): /nix/store/aq7nlj4jj0zmx0gyq0434b9k03pvwiwv-harfbuzz-7.3.0/lib/libharfbuzz.dylib
-- Found HarfBuzz: /nix/store/81iqrh7a694lsml9l9sh545586fdwqda-harfbuzz-7.3.0-dev/include/harfbuzz (found version "7.3.0") 
-- Found Fontconfig: /nix/store/a08s8bwfbsh1i6cr04psrrgy2560h5ik-fontconfig-2.14.2-lib/lib/libfontconfig.dylib (found version "2.14.2") 
-- Found OCC: /nix/store/vpy88rx745bjf9dpxgrjxdqpjg1rdsdg-opencascade-occt-7.6.2/include/opencascade (found version "7.6.2") 
-- Found OpenCASCADE Standard Edition version: 7.6.2
--  ++ OpenCASCADE Standard Edition include directory: /nix/store/vpy88rx745bjf9dpxgrjxdqpjg1rdsdg-opencascade-occt-7.6.2/include/opencascade
--  ++ OpenCASCADE Standard Edition shared libraries directory: /nix/store/vpy88rx745bjf9dpxgrjxdqpjg1rdsdg-opencascade-occt-7.6.2/lib
-- Found SWIG: /nix/store/h51c6ji8v0vhf6yg905dvsjppqm0jxkc-swig-4.0.2/bin/swig (found suitable version "4.0.2", minimum required is "4.0") 
-- Found PythonInterp: /nix/store/six35arbsdi3zw9278xvq3zh647sx6ik-python3-3.11.7/bin/python3 (found suitable version "3.11.7", minimum required is "3.6") 
-- Check for installed Python Interpreter -- found
<string>:1: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
<string>:1: DeprecationWarning: The distutils.sysconfig module is deprecated, use sysconfig instead
-- Python module install path: /tmp/nix-build-kicad-base-7.0.9.drv-0/source/build/kicad/KiCad.app/Contents/Frameworks/Python.framework/Versions/3.11/lib/python3.11/site-packages
-- Found PythonLibs: /nix/store/six35arbsdi3zw9278xvq3zh647sx6ik-python3-3.11.7/lib/libpython3.11.dylib (found suitable version "3.11.7", minimum required is "3.6") 
[0mCMake Deprecation Warning at thirdparty/pybind11/CMakeLists.txt:8 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

[0m
-- pybind11 v2.9.2 
-- Found PythonLibs: /nix/store/six35arbsdi3zw9278xvq3zh647sx6ik-python3-3.11.7/lib/libpython3.11.dylib
-- Performing Test HAS_FLTO
-- Performing Test HAS_FLTO - Failed
-- Performing Test HAS_FLTO_THIN
-- Performing Test HAS_FLTO_THIN - Failed
[31mCMake Error at cmake/FindwxPython.cmake:66 (message):
  Unknown wxPython/Phoenix version string:
Call Stack (most recent call first):
  CMakeLists.txt:912 (find_package)

[0m
-- Configuring incomplete, errors occurred!
```

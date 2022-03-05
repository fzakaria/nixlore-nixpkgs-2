From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: root: Probable substitution error on CMakeLists.txt causing repeated lines in $out/cmake/ROOTConfig.cmake
Date: Sat, 05 Mar 2022 00:48:42 +0000
Message-ID: <162831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162831
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In the build result of package `root`, `$out/cmake/ROOTConfig.cmake` is full of
```CMake
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
```
It seems that all the lines involving `set()` has been mistakenly replaced with this one.

This is the probable cause of the symbol-not-found error when trying to run the tests (https://github.com/root-project/root/pull/9518#issuecomment-1058217215).

### Steps To Reproduce
Steps to reproduce the behavior:
1.  Build the package `root` against nixos-unstable
2.  View `result/cmake/ROOTConfig.cmake`
3.  See the repeated lines.

### Expected behavior
CMake variables other than nlohmann_json_DIR to appear so that dependent CMake-based packages and tests can build.

### Screenshots
![Screenshot_20220305_083754](https://user-images.githubusercontent.com/44064051/156859757-b1deb659-4913-4df6-97ff-9766eb30bf16.png)

### Additional context
`ROOTConfig.cmake`
```CMake
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# ROOT CMake Configuration File for External Projects
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# This file is configured by ROOT for use by an external project
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# As this file is configured by ROOT's CMake system it SHOULD NOT BE EDITED
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# It defines the following variables
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#  ROOT_INCLUDE_DIRS - include directories for ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#  ROOT_DEFINITIONS  - compile definitions needed to use ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#  ROOT_LIBRARIES    - libraries to link against
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#  ROOT_USE_FILE     - path to a CMake module which may be included to help
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#                      setup CMake variables and useful Macros
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# You may supply a version number through find_package which will be checked
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# against the version of this build. Standard CMake logic is used so that
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# the EXACT flag may be passed, and otherwise this build will report itself
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# as compatible with the requested version if:
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#  VERSION_OF_THIS_BUILD >= VERSION_REQUESTED
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# If you specify components and use the REQUIRED option to find_package, then
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# the module will issue a FATAL_ERROR if this build of ROOT does not have
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# the requested component(s). Components are any optional ROOT library, which
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# will be added into the ROOT_LIBRARIES variable.
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# The list of options available generally corresponds to the optional extras
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# that ROOT can be built are also made available to the dependent project as
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# ROOT_{option}_FOUND
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# ===========================================================================
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# DEBUG : print out the variables passed via find_package arguments
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
if(ROOT_CONFIG_DEBUG)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    message(STATUS "ROOTCFG_DEBUG : ROOT_VERSION         = ${ROOT_VERSION}")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    message(STATUS "ROOTCFG_DEBUG : ROOT_FIND_VERSION    = ${ROOT_FIND_VERSION}")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    message(STATUS "ROOTCFG_DEBUG : ROOT_FIND_REQUIRED   = ${ROOT_FIND_REQUIRED}")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    message(STATUS "ROOTCFG_DEBUG : ROOT_FIND_COMPONENTS = ${ROOT_FIND_COMPONENTS}")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    foreach(_cpt ${ROOT_FIND_COMPONENTS})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
       message(STATUS "ROOTCFG_DEBUG : ROOT_FIND_REQUIRED_${_cpt} = ${ROOT_FIND_REQUIRED_${_cpt}}")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    endforeach()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Locate ourselves, since all other config files should have been installed
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# alongside us...
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
get_filename_component(_thisdir "${CMAKE_CURRENT_LIST_FILE}" PATH)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#-----------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Provide *recommended* compiler flags used by this build of ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Don't mess with the actual CMAKE_CXX_FLAGS!!!
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# It's up to the user what to do with these
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(ROOT_DEFINITIONS "")
set(ROOT_CXX_FLAGS " -std=c++14 -pipe -fsigned-char -pthread")
set(ROOT_C_FLAGS " -pipe -pthread")
set(ROOT_fortran_FLAGS " -std=legacy")
set(ROOT_EXE_LINKER_FLAGS " -rdynamic")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Configure the path to the ROOT headers, using a relative path if possible.
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# This is only known at CMake time, so we expand a CMake supplied variable.
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

# ROOT configured for the install with relative paths, so use these
get_filename_component(_ROOT_INCLUDE_DIRS "${_thisdir}/../include" REALPATH)
# resolve relative paths to absolute system paths
get_filename_component(ROOT_INCLUDE_DIRS "${_ROOT_INCLUDE_DIRS}" REALPATH)

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

# ROOT configured for the install with relative paths, so use these
get_filename_component(_ROOT_LIBRARY_DIR "${_thisdir}/../lib" REALPATH)
# resolve relative paths to absolute system paths
get_filename_component(ROOT_LIBRARY_DIR "${_ROOT_LIBRARY_DIR}" REALPATH)

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

# ROOT configured for the install with relative paths, so use these
get_filename_component(_ROOT_BINDIR "${_thisdir}/../bin" REALPATH)
# resolve relative paths to absolute system paths
get_filename_component(ROOT_BINDIR "${_ROOT_BINDIR}" REALPATH)

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

# Deprecated value, please don't use it and use ROOT_BINDIR instead.
get_filename_component(ROOT_BINARY_DIR "${ROOT_BINDIR}" REALPATH)

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Python version used to build ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(ROOT_PYTHON_VERSION 3.9.10)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Include RootMacros.cmake to get ROOT's CMake macros
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
include("${_thisdir}/RootMacros.cmake")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Include the file listing all the imported targets and options
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
if(NOT CMAKE_PROJECT_NAME STREQUAL ROOT)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  include("${_thisdir}/ROOTConfig-targets.cmake")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Setup components and options
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(_root_enabled_options  asimage builtin_clang builtin_cling dataframe exceptions gdml http imt mathmore mlp opengl pyroot roofit rpath runtime_cxxmodules shared tmva tmva-cpu tmva-pymva spectrum x11 xml)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(_root_all_options  alien arrow asimage asserts builtin_afterimage builtin_cfitsio builtin_clang builtin_cling builtin_davix builtin_fftw3 builtin_freetype builtin_ftgl builtin_gl2ps builtin_glew builtin_gsl builtin_llvm builtin_lz4 builtin_lzma builtin_nlohmannjson builtin_openssl builtin_openui5 builtin_pcre builtin_tbb builtin_unuran builtin_vc builtin_vdt builtin_veccore builtin_xrootd builtin_xxhash builtin_zlib builtin_zstd ccache distcc cefweb clad cocoa coverage cuda cudnn cxxmodules dataframe test_distrdf_pyspark davix dcache dev exceptions fftw3 fitsio fortran gdml gfal gnuinstall gsl_shared gviz http fcgi imt jemalloc libcxx macos_native mathmore memory_termination memstat mlp minuit2 monalisa mpi mysql odbc opengl oracle pgsql pyroot pyroot_legacy pythia6_nolink pythia6 pythia8 qt5web r roofit webgui root7 rpath runtime_cxxmodules shadowpw shared soversion sqlite ssl tcmalloc tmva tmva-cpu tmva-gpu tmva-pymva tmva-rmva spectrum unuran uring vc vmc vdt veccore vecgeom win_broken_tests winrtdebug x11 xml xrootd xproofd)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
foreach(_opt ${_root_enabled_options})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  set(ROOT_${_opt}_FOUND TRUE)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endforeach()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Find external packages which were used in ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
if (NOT ROOT_builtin_nlohmannjson_FOUND)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  include(CMakeFindDependencyMacro)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  find_dependency(nlohmann_json 3.10.2)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Now set them to ROOT_LIBRARIES
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(ROOT_LIBRARIES)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
if(MSVC)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  set(CMAKE_FIND_LIBRARY_PREFIXES "lib")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  set(CMAKE_FIND_LIBRARY_SUFFIXES ".lib" ".dll")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
foreach(_cpt Core Imt RIO Net Hist Graf Graf3d Gpad ROOTDataFrame Tree TreePlayer Rint Postscript Matrix Physics MathCore Thread MultiProc ROOTVecOps ${ROOT_FIND_COMPONENTS})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  find_library(ROOT_${_cpt}_LIBRARY ${_cpt} HINTS ${ROOT_LIBRARY_DIR})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  if(ROOT_${_cpt}_LIBRARY)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    mark_as_advanced(ROOT_${_cpt}_LIBRARY)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    list(APPEND ROOT_LIBRARIES ${ROOT_${_cpt}_LIBRARY})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    list(REMOVE_ITEM ROOT_FIND_COMPONENTS ${_cpt})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endforeach()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
if(ROOT_LIBRARIES)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  list(REMOVE_DUPLICATES ROOT_LIBRARIES)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Locate the tools
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(ROOT_ALL_TOOLS genreflex genmap root rootcint rootcling hadd rootls rootrm rootmv rootmkdir rootcp rootdraw rootbrowse)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
foreach(_cpt ${ROOT_ALL_TOOLS})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  if(NOT ROOT_${_cpt}_CMD)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    find_program(ROOT_${_cpt}_CMD ${_cpt} HINTS ${ROOT_BINDIR})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    if(ROOT_${_cpt}_CMD)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
      mark_as_advanced(ROOT_${_cpt}_CMD)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
  endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endforeach()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(ROOT_EXECUTABLE ${ROOT_root_CMD})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Point the user to the ROOTUseFile.cmake file which they may wish to include
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# to help them with setting up ROOT
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
set(ROOT_USE_FILE ${_thisdir}/ROOTUseFile.cmake)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")

set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#----------------------------------------------------------------------------
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# Finally, handle any remaining components.
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# We should have dealt with all available components above, and removed them
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# from the list of FIND_COMPONENTS so any left we either didn't find or don't
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
# know about. Emit a warning if REQUIRED isn't set, or FATAL_ERROR otherwise
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
#
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
list(REMOVE_DUPLICATES ROOT_FIND_COMPONENTS)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
foreach(_remaining ${ROOT_FIND_COMPONENTS})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    if(ROOT_FIND_REQUIRED_${_remaining})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
        message(FATAL_ERROR "ROOT component ${_remaining} not found")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    elseif(NOT ROOT_FIND_QUIETLY)
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
        message(WARNING " ROOT component ${_remaining} not found")
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    endif()
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
    unset(ROOT_FIND_REQUIRED_${_remaining})
set(nlohmann_json_DIR "/nix/store/ymiazh803grfwgcr6rx6g1ymg67f5xz9-nlohmann_json-3.10.2/lib/cmake/nlohmann_json/")
endforeach()
```
### Notify maintainers

@veprbl

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/store/f5hg16l66fhp7qpszkn82fazh2x4pnin-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162831

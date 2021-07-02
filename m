From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] expat: Fix cmake config files
Date: Fri, 02 Jul 2021 16:16:21 +0000
Message-ID: <128997.c873111449@nixpkgs.nixlore.dev>
In-Reply-To: <128997@nixpkgs.nixlore.dev>
References: <128997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128997#issuecomment-873111449
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a 50:50 situation. There may be a problem with the paths passed via the `configure`-based build system not being properly reflected in the final CMake modules. But some automatic NixOS packaging decisions screw with a different assumption. Consider this configuration:

`./configure --prefix=$PWD/target-prefix --includedir=$PWD/include-prefix/include --libdir=$PWD/lib-prefix/lib`

On a Ubuntu 18.04.5 system after `make && make install`, `expat.cmake` in `$PWD/lib-prefix/lib/cmake/expat-2.4.1/expat.cmake` reads:
```cmake
# Compute the installation prefix relative to this file.
get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_FILE}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
if(_IMPORT_PREFIX STREQUAL "/")
  set(_IMPORT_PREFIX "") 
endif()

# Create imported target expat::expat
add_library(expat::expat SHARED IMPORTED)

set_target_properties(expat::expat PROPERTIES
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"
)
```
Running the 4 `get_filename_component` calls on `$PWD/lib-prefix/lib/cmake/expat-2.4.1/expat.cmake` would give you the equivalent to `$PWD/lib-prefix` in `_IMPORT_PREFIX`.  `$PWD/lib-prefix/include` doesn't match the ` --includedir=$PWD/include-prefix/include` path specified via `configure`, so it would fail on finding the headers.

This is what would happen on NixOS as well, but the `<libdir>/cmake` directory gets moved to `<includedir>/../lib/cmake` post-installation, with the rationale that all the headers & build-related files should be under the same prefix. So the include directory is now found under the same prefix, but the libraries aren't.

The last path component of the `--libdir` makes it into the CMake files: `--libdir=$PWD/lib-prefix/lib32` gives me `IMPORTED_LOCATION_NOCONFIG "${_IMPORT_PREFIX}/lib32/libexpat.so.1.8.1"`.
The same doesn't apply to `--includedir`: `--includedir=$PWD/include-prefix/include32` (nonsensical but still) results in the same `INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include"` as before.

I hope this helps you with reproducing the bug on your end.

From: "mrexodia" <mrexodia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake incorrect absolute include/lib paths tracking issue
Date: Fri, 09 Aug 2024 11:11:28 +0000
Message-ID: <144170.c2277712371@nixpkgs.nixlore.dev>
In-Reply-To: <144170@nixpkgs.nixlore.dev>
References: <144170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144170#issuecomment-2277712371
X-GitHub-Login: mrexodia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your detailed explanation! I understand that Nix basically has multiple prefixes and there is no proper CMake support for this, so the absolute `CMAKE_INSTALL_FULL_LIBDIR` is suggested as a workaround to make things work in Nix.

> Alternately, we could implement it as a third-party module and promote using that. This is actually what I did with the [join_paths](https://gitlab.kitware.com/cmake/cmake/-/issues/19568) since, until recently, there was no such function in CMake. Thankfully CMake ≥ 3.20 contains [path relativization function](https://cmake.org/cmake/help/latest/command/cmake_path.html#relative-path). But it would be much larger beast not based on any existing standard and thus significantly harder to push.

For me the big problem here is that the proposed 'solution' (to use `CMAKE_INSTALL_FULL_*DIR`) in the Nix hook is actually wrong, since it breaks relocatable packages that work on every other OS just fine. In my experience, project maintainers do not understand CMake and they do not want to either. This means that patches are accepted blindly, and/or they just copy from examples/previous projects.

Considering this, I think it is extremely important that a 'canonical' example solution is created and this is what the hooks warnings actually link to. This example should work on Nix with absolute paths, but not break the **much more common** scenario where relative paths are used. Your example is a start, but it only deals with `pkg-config` and not CMake config packages.

My solution for the capstone project (which works since at least CMake 3.0)
```cmake
    # Support absolute installation paths (discussion: https://github.com/NixOS/nixpkgs/issues/144170)
    if(IS_ABSOLUTE ${CMAKE_INSTALL_LIBDIR})
        set(CAPSTONE_PKGCONFIG_INSTALL_LIBDIR ${CMAKE_INSTALL_LIBDIR})
        set(CAPSTONE_CMAKE_INSTALL_LIBDIR ${CMAKE_INSTALL_LIBDIR})
    else()
        set(CAPSTONE_PKGCONFIG_INSTALL_LIBDIR "\${prefix}/${CMAKE_INSTALL_LIBDIR}")
        set(CAPSTONE_CMAKE_INSTALL_LIBDIR "\${PACKAGE_PREFIX_DIR}/${CMAKE_INSTALL_LIBDIR}")
    endif()
    if(IS_ABSOLUTE ${CMAKE_INSTALL_INCLUDEDIR})
        set(CAPSTONE_PKGCONFIG_INSTALL_INCLUDEDIR ${CMAKE_INSTALL_INCLUDEDIR})
        set(CAPSTONE_CMAKE_INSTALL_INCLUDEDIR ${CMAKE_INSTALL_INCLUDEDIR})
    else()
        set(CAPSTONE_PKGCONFIG_INSTALL_INCLUDEDIR "\${prefix}/${CMAKE_INSTALL_INCLUDEDIR}")
        set(CAPSTONE_CMAKE_INSTALL_INCLUDEDIR "\${PACKAGE_PREFIX_DIR}/${CMAKE_INSTALL_INCLUDEDIR}")
    endif()
```
And then these variables are expanded in the `capstone.pc.in` like this:
```
prefix=@CMAKE_INSTALL_PREFIX@
exec_prefix=${prefix}
libdir=@CAPSTONE_PKGCONFIG_INSTALL_LIBDIR@
includedir=@CAPSTONE_PKGCONFIG_INSTALL_INCLUDEDIR@
```
And `capstone-config.cmake.in`:
```
@PACKAGE_INIT@

set_and_check(capstone_INCLUDE_DIR "@CAPSTONE_CMAKE_INSTALL_INCLUDEDIR@")
set_and_check(capstone_LIB_DIR "@CAPSTONE_CMAKE_INSTALL_LIBDIR@")

include("${CMAKE_CURRENT_LIST_DIR}/capstone-targets.cmake")
```
This is somewhat similar to the solution by @2xsaiko (except that solution would actually break Nix packages if I understand your comments about the split `-dev` package correctly).

Since CMake 3.7 there is also the [`CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT`](https://cmake.org/cmake/help/latest/variable/CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT.html), which could also be used to switch between relocatable and prefix-known-at-configure-time modes.

> But I think most people have currently given up on relocatability since that does not work in practice for most packages anyway

This might be the case for `pkg-config` projects (although https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/ seems to suggest otherwise). But many projects using CMake's `<package>-config.cmake` mechanism are fully relocatable per default (LLVM, Z3, fmt, spdlog, gflags, glog, googletest).

I think you are mixing relocatable in Nix and relocatable on all other operating systems though. In practice this is working just fine (with some `$ORIGIN` rpath tricks for shared libraries on Linux).

> There is often no way (or at least not a portable one) to get current path to the resource being executed, which makes using relative paths impossible.

The meaning of 'portable' is also overloaded here, but using `std::filesystem` on `argv[0]` to get the absolute path works just fine on all operating systems for me. For shared libraries this is a bit different and hardcoded data directories are definitely an issue, but I think this is a solvable problem if the package maintainer actually cares about relocatable packages.

> Don’t get me wrong, full relocatability would be nice since it would allow us to relocate /nix/store itself

If I understand you correctly this will not ever be possible, because there is no way to relatively point to the right libraries if there is a separate `-dev` folder?

> In fact, GNUInstallDirs does not have the concept of pkgconfigdir so we are moving the .pc files to dev output ourselves, without the knowledge of CMake.

Wouldn't it be an idea to let Nix parser and rewrite the `.pc` files then, instead of using an absolute path for the LIBDIR? If this splitting is done by Nix anyway, why not go all the way? You could do `CMAKE_INSTALL_INCLUDEDIR=include-nix-<hash>` (and similar for other dirs) and then reconstruct the package as-needed. You have the `nix-<hash>` you can grep for so it might be technically possible to automatically adjust packages using relative paths (since you know the absolute path to the install prefix + absolute paths you want the include/lib/whatever dir to be in)?

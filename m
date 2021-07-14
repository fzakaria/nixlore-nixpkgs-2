From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.4.0 -> 1.5.0
Date: Wed, 14 Jul 2021 01:00:40 +0000
Message-ID: <126794.c879501848@nixpkgs.nixlore.dev>
In-Reply-To: <126794@nixpkgs.nixlore.dev>
References: <126794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126794#issuecomment-879501848
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bumped my lock forward and this change seems to be breaking my compilation of kdl_conversions 1.13.2, I get:

```
kdl_conversions> CMake Warning (dev) at /nix/store/paviiys71gp7bizzc57d1rdc9w4y79vg-cmake-3.19.7/share/cmake-3.19/Modules/FindPackageHandleStandardArgs.cmake:426 (message):
kdl_conversions>   The package name passed to `find_package_handle_standard_args` (Eigen3)
kdl_conversions>   does not match the name of the calling package (orocos_kdl).  This can lead
kdl_conversions>   to problems in calling code that expects `find_package` result variables
kdl_conversions>   (e.g., `_FOUND`) to follow a certain pattern.
kdl_conversions> Call Stack (most recent call first):
kdl_conversions>   /nix/store/lyhybqfhdzllwvnhx7cvw9pb3p5vn6yx-orocos-kdl-1.5.0/share/orocos_kdl/cmake/FindEigen3.cmake:85 (find_package_handle_standard_args)
kdl_conversions>   /nix/store/lyhybqfhdzllwvnhx7cvw9pb3p5vn6yx-orocos-kdl-1.5.0/share/orocos_kdl/cmake/orocos_kdl-config.cmake:13 (include)
kdl_conversions>   CMakeLists.txt:5 (find_package)
kdl_conversions> This warning is for project developers.  Use -Wno-dev to suppress it.
kdl_conversions> -- Could NOT find Eigen3 (missing: EIGEN3_INCLUDE_DIR EIGEN3_VERSION_OK) (Required is at least version "2.91.0")
kdl_conversions> -- Configuring done
kdl_conversions> CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
kdl_conversions> Please set them or make sure they are set and tested correctly in the CMake files:
kdl_conversions> EIGEN3_INCLUDE_DIR (ADVANCED)
```

When I use an override to roll back to ocoros_kdl 1.4, the problem goes away. Looks like in 1.4, the eigen path only ends up in the pkgconfig file:

```
$ cat result14/lib/pkgconfig/orocos-kdl.pc
prefix=/nix/store/v7j43x1mdv0ipdkzmjhgi6w0iqc033c7-orocos-kdl-1.4.0
libdir=${prefix}/lib
includedir=${prefix}/include

Name: orocos-kdl
Description: The Orocos Kinematics and Dynamics Library
Requires:
Version: 1.4.0
Libs: -L${libdir} -lorocos-kdl
Cflags: -I${includedir}  -I/nix/store/n4kg1n9b474h1yd6k57gmz483392kz7f-eigen-3.3.7/include/eigen3
```

But for 1.5, the whole Eigen find module is included as well in `result/share/orocos_kdl/cmake/FindEigen3.cmake`.

Is this breaking for you too @lopsided98, or just me?

----

Looks like `eigen` now ships its own CMake module— maybe this vendored one should be patched out of orocos-kdl and a propagated input be added instead?

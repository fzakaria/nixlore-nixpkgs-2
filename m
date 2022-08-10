From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer: build failure since staging-next 2022-07-29
Date: Wed, 10 Aug 2022 00:25:25 +0000
Message-ID: <185808.c1210018629@nixpkgs.nixlore.dev>
In-Reply-To: <185808@nixpkgs.nixlore.dev>
References: <185808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185808#issuecomment-1210018629
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to add my two cents:
> 
> It is not failing for me, it is just not going anywhere. After more than 12 hours, there is still the following process eating a single core of my CPU.
> 
> ```
> /nix/store/kia8xygy2r9iblwbjrl163j4bpz84wz7-gcc-wrapper-11.3.0/bin/as -I /nix/store/wxsyxbr2nr2dccw5gsc5xabkjv00g9q7-dbus-1.14.0-dev/include/dbus-1.0 -I /nix/store/0zs6d6hkmb8z32z2q8f60qv0hx39ql66-dbus-1.14.0-lib/lib/dbus-1.0/include -I /build/source/src -I /build/source/build/src/platform -I /build/source/tests -I /build/source/build/src/libslic3r -I /build/source/src/libnest2d/include -I /build/source/src/miniz -I /build/source/src/glu-libtess/include -I /build/source/src/qhull/src --gdwarf-5 --64 --compress-debug-sections -o CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.o /build/cchQACR0.s
> ```

Is it hanging at the same point each time? In this case it is "just" a test that fails, so on one hand limiting compilation to just the test suite could help narrowing it down (the tests are compiled during buildPhase atm as I haven't figured out how cmake targets interact with the build and test phases during build).

On the other hand disabling the test module in the cmake config might give an indication of the compilation works otherwise.

Edit:

I've taken a look and it also happens on my machine.

To just build the problematic file add the following to the prusa-slicer derivation

```
  preBuild = ''
    cd tests/libslic3r
    time make test_hollowing.cpp.o
    time make test_voronoi.cpp.o
    exit 1
  '';
```

It should just build two of the test files, one that should build just fine and the one that hangs. It also times the build. For rev 70b75dd824ae0bf16f06f88783dbb117f8047bcd (a previously working rev) building takes about 55s on my machine.

```
prusa-slicer> Building CXX object tests/libslic3r/CMakeFiles/libslic3r_tests.dir/test_hollowing.cpp.o
prusa-slicer> real      0m4.277s
prusa-slicer> user      0m3.969s
prusa-slicer> sys       0m0.292s
prusa-slicer> Building CXX object tests/libslic3r/CMakeFiles/libslic3r_tests.dir/test_voronoi.cpp.o
prusa-slicer> real      0m54.836s
prusa-slicer> user      0m54.125s
prusa-slicer> sys       0m0.689s
```

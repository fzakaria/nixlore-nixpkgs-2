From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Tue, 17 Aug 2021 23:32:04 +0000
Message-ID: <108496.c900698909@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-900698909
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered this problem trying to fix `shogun` tests and I decide to investigate if setting `-DCMAKE_SKIP_BUILD_RPATH=OFF` may cause any strange issues.

But first, I don't think this PR is properly created. It just merged `staging` back instead of rebasing, and it shouldn't modify all derivations setting `-DCMAKE_SKIP_BUILD_RPATH=OFF`, at least not in the same commit. It just makes hard to track the main change with all the noise of the modified derivations.

(And removing the flag from `cmake/setup-hook.sh` doesn't change anything for those derivations because the default is `OFF`. It should be left to the maintainers to remove, as the maintainers that set `LD_LIBRARY_PATH` to run the tests should also remove that. And the maintainers that set `doCheck = false` should see if now the tests work.)

------

I've created a simple CMake project over the weekend to test the different settings: https://github.com/smancill/nix-cmake-rpath. Much more simple to build and modify than using a real Cmake project from nixpkgs.

It creates a library with a nixpkgs dependency, and an executable that depends on the library.

Note that the project does define `CMAKE_INSTALL_RPATH` with the recommended `$ORIGIN $ORIGIN/../lib` (`@loader_path @loader_path/../lib`) value, as many other projects following CMake practices may do.


#### `-DCMAKE_SKIP_BUILD_RPATH=OFF -DCMAKE_SKIP_INSTALL_RPAH=OFF` (this PR)

I don't see anything wrong. The tests work, the installed executable runs and the dependencies are listed just fine. But note that the project-defined RPATH is prepended on Linux and appended on macOS. I don't know at what point and what hook or wrapper adds the Nix store paths to RPATH.

Linux:

```
$ readelf -d ./result/bin/hello
 0x0000000000000001 (NEEDED)             Shared library: [libhello.so]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [$ORIGIN:$ORIGIN/../lib:/nix/store/l2c2yjc3jflp165hi0jr7k4phl0j3w3x-cmake-rpath-test-1/lib:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib]

$ readelf -d ./result/lib/libhello.so
 0x0000000000000001 (NEEDED)             Shared library: [libjsoncpp.so.22]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [$ORIGIN:$ORIGIN/../lib:/nix/store/z0vyrjz2sr6i1af690li3kma3mm04m9a-jsoncpp-1.9.2/lib:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib]
```

macOS:

```
$ otool -L ./result/bin/hello
./result/bin/hello:
        /nix/store/7rnk68d1m18sqkcny9jq9kzqb1mdyk9c-cmake-rpath-test-1/lib/libhello.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/my1n5lz1d0f6asj5a44vzp5pyf8ws869-jsoncpp-1.9.4/lib/libjsoncpp.24.dylib (compatibility version 24.0.0, current version 1.9.4)
        /nix/store/fsz5rxl37pamwhqkmp9w4jryfc4pfky3-libcxx-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)

$ otool -l ./result/bin/hello | grep -A2 LC_RPATH
          cmd LC_RPATH
      cmdsize 96
         path /nix/store/w9vgngyar0ykvmamm6k0bf5k9yn9kbhb-swift-corefoundation/Library/Frameworks (offset 12)
--
          cmd LC_RPATH
      cmdsize 32
         path @loader_path (offset 12)
--
          cmd LC_RPATH
      cmdsize 32
         path @loader_path/../lib (offset 12)

$ otool -D ./result/lib/libhello.dylib
./result/lib/libhello.dylib:
/nix/store/7rnk68d1m18sqkcny9jq9kzqb1mdyk9c-cmake-rpath-test-1/lib/libhello.dylib

$ otool -L ./result/lib/libhello.dylib
./result/lib/libhello.dylib:
        /nix/store/7rnk68d1m18sqkcny9jq9kzqb1mdyk9c-cmake-rpath-test-1/lib/libhello.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/my1n5lz1d0f6asj5a44vzp5pyf8ws869-jsoncpp-1.9.4/lib/libjsoncpp.24.dylib (compatibility version 24.0.0, current version 1.9.4)
        /nix/store/fsz5rxl37pamwhqkmp9w4jryfc4pfky3-libcxx-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)

$ otool -l ./result/lib/libhello.dylib | grep -A2 LC_RPATH
          cmd LC_RPATH
      cmdsize 96
         path /nix/store/w9vgngyar0ykvmamm6k0bf5k9yn9kbhb-swift-corefoundation/Library/Frameworks (offset 12)
--
          cmd LC_RPATH
      cmdsize 32
         path @loader_path (offset 12)
--
          cmd LC_RPATH
      cmdsize 32
         path @loader_path/../lib (offset 12)
```

#### `-DCMAKE_SKIP_BUILD_RPATH=OFF -DCMAKE_SKIP_INSTALL_RPAH=ON`

Maybe what is really wanted is `-DCMAKE_SKIP_INSTALL_RPAH=ON`? The build RPATH is still set so the tests work, but the install RPATH is not modified with the project-defined RPATH. Nix dependencies still appear in the RPATH just fine.

Linux:

```
$ readelf -d ./result/bin/hello
 0x0000000000000001 (NEEDED)             Shared library: [libhello.so]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/b2hiir3xszfl6cwzf3naz1zgbhfyw7j3-cmake-rpath-test-1/lib:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib]

$ readelf -d ./result/lib/libhello.so
 0x0000000000000001 (NEEDED)             Shared library: [libjsoncpp.so.22]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/z0vyrjz2sr6i1af690li3kma3mm04m9a-jsoncpp-1.9.2/lib:/nix/store/jvjchabdmcxlwjhbiii5sy6d2hcg6z7r-glibc-2.31/lib:/nix/store/mijx85pw9jn3bhzii3jl0kv5m2sjq7zq-gcc-9.3.0-lib/lib]
```

macOS:

```
$ otool -L ./result/bin/hello
./result/bin/hello:
        /nix/store/iv98gr32ffxvsg10q1104bp1m6rqbywi-cmake-rpath-test-1/lib/libhello.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/my1n5lz1d0f6asj5a44vzp5pyf8ws869-jsoncpp-1.9.4/lib/libjsoncpp.24.dylib (compatibility version 24.0.0, current version 1.9.4)
        /nix/store/fsz5rxl37pamwhqkmp9w4jryfc4pfky3-libcxx-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)

$ otool -l ./result/bin/hello | grep -A2 LC_RPATH
          cmd LC_RPATH
      cmdsize 96
         path /nix/store/w9vgngyar0ykvmamm6k0bf5k9yn9kbhb-swift-corefoundation/Library/Frameworks (offset 12)

$ otool -D ./result/lib/libhello.dylib
./result/lib/libhello.dylib:
/nix/store/iv98gr32ffxvsg10q1104bp1m6rqbywi-cmake-rpath-test-1/lib/libhello.dylib

$ otool -L ./result/lib/libhello.dylib
./result/lib/libhello.dylib:
        /nix/store/iv98gr32ffxvsg10q1104bp1m6rqbywi-cmake-rpath-test-1/lib/libhello.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/my1n5lz1d0f6asj5a44vzp5pyf8ws869-jsoncpp-1.9.4/lib/libjsoncpp.24.dylib (compatibility version 24.0.0, current version 1.9.4)
        /nix/store/fsz5rxl37pamwhqkmp9w4jryfc4pfky3-libcxx-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)

$ otool -l ./result/lib/libhello.dylib | grep -A2 LC_RPATH
          cmd LC_RPATH
      cmdsize 96
         path /nix/store/w9vgngyar0ykvmamm6k0bf5k9yn9kbhb-swift-corefoundation/Library/Frameworks (offset 12)
```

----

My GitHub repo allows to try different combinations of settings to see how they affect the RPATH. Or the `CMakeLists.txt` can be directly modified with other RPATH related variables.

I am not sure about that Darwin `stdenv` error of previous PR or how to test it. Just build the `stdenv`?

From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Tue, 29 Jun 2021 02:13:58 +0000
Message-ID: <127522.c870173496@nixpkgs.nixlore.dev>
In-Reply-To: <127522@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#issuecomment-870173496
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't building for me :disappointed:. Maybe I'm doing something wrong? It builds fine in https://github.com/NixOS/nixpkgs/commit/9959bb87e828206c365d87fee72ff740a4a89dcc, but not in current master (https://github.com/NixOS/nixpkgs/commit/a7776f951e7d74743c141dcce8a1789dea3c76fe).

 `git bisect` says that it was broken in https://github.com/NixOS/nixpkgs/commit/d6234c2165eb670aaaa2071d976a66fcc3a082fb, but I don't know how helpful that is since that commit is a big merge.

Here is the build output of `nix build nixpkgs/a7776f951e7d74743c141dcce8a1789dea3c76fe#opencolorio --print-build-logs` on `x86_64-linux` (NixOS 21.11.20210625.e1f8852):

 Build output
```text
opencolorio> unpacking sources
opencolorio> unpacking source archive /nix/store/xns2qwzrd2ilsqrmd7818f22lgysbyx8-source
opencolorio> source root is source
opencolorio> patching sources
opencolorio> configuring
opencolorio> fixing cmake files...
opencolorio> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/share/doc/OpenColorIO -DCMAKE_INSTALL_INFODIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/aigvlxh2aqjqd1wcnk1dr8cjml6dq846-binutils-2.35.1/bin/strip -DCMAKE_RANLIB=/nix/store/aigvlxh2aqjqd1wcnk1dr8cjml6dq846-binutils-2.35.1/bin/ranlib -DCMAKE_AR=/nix/store/aigvlxh2aqjqd1wcnk1dr8cjml6dq846-binutils-2.35.1/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/kvij6vg4iiz26j206xll43yhz1lg401f-opencolorio-2.0.1 -DOCIO_INSTALL_EXT_PACKAGES=NONE
opencolorio> -- The CXX compiler identification is GNU 10.3.0
opencolorio> -- The C compiler identification is GNU 10.3.0
opencolorio> -- Detecting CXX compiler ABI info
opencolorio> -- Detecting CXX compiler ABI info - done
opencolorio> -- Check for working CXX compiler: /nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/g++ - skipped
opencolorio> -- Detecting CXX compile features
opencolorio> -- Detecting CXX compile features - done
opencolorio> -- Detecting C compiler ABI info
opencolorio> -- Detecting C compiler ABI info - done
opencolorio> -- Check for working C compiler: /nix/store/x0xd1vp2w7n38g0hzflzy8p6hyl0dwic-gcc-wrapper-10.3.0/bin/gcc - skipped
opencolorio> -- Detecting C compile features
opencolorio> -- Detecting C compile features - done
opencolorio> -- Setting C++ version to '11' as none was specified.
opencolorio> -- Performing Test COMPILER_SUPPORTS_CXX11
opencolorio> -- Performing Test COMPILER_SUPPORTS_CXX11 - Success
opencolorio> -- Found OpenGL: /nix/store/alk4sk1zagxpi0k7czkgs6fm63kmy13c-libGL-1.3.3/lib/libOpenGL.so  found components: OpenGL
opencolorio> -- Found GLEW: /nix/store/fqfs5iffsb6rdbamjfm5v02zkcph6wbv-glew-2.2.0-dev/include (found version "2.2.0")
opencolorio> -- Found GLUT: /nix/store/91b165nnnz5f3wnxg6dzly4fqahl4bw9-freeglut-3.2.1/lib/libglut.so
opencolorio> -- GLVND supported
opencolorio> -- Performing Test HAVE_SSE2
opencolorio> -- Performing Test HAVE_SSE2 - Success
opencolorio> -- Setting SOVERSION to '2.0' as none was specified.
opencolorio> CMake Error at /nix/store/hmnywaai8pbahlxriayriwfdviv8nzg4-expat-2.4.1-dev/lib/cmake/expat-2.4.1/expat.cmake:74 (message):
opencolorio>   The imported target "expat::expat" references the file
opencolorio>      "/nix/store/hmnywaai8pbahlxriayriwfdviv8nzg4-expat-2.4.1-dev/lib/libexpat.so.1.8.1"
opencolorio>   but this file does not exist.  Possible reasons include:
opencolorio>   * The file was deleted, renamed, or moved to another location.
opencolorio>   * An install or uninstall procedure did not complete successfully.
opencolorio>   * The installation package was faulty and contained
opencolorio>      "/nix/store/hmnywaai8pbahlxriayriwfdviv8nzg4-expat-2.4.1-dev/lib/cmake/expat-2.4.1/expat.cmake"
opencolorio>   but not all the files it references.
opencolorio> Call Stack (most recent call first):
opencolorio>   /nix/store/hmnywaai8pbahlxriayriwfdviv8nzg4-expat-2.4.1-dev/lib/cmake/expat-2.4.1/expat-config.cmake:35 (include)
opencolorio>   share/cmake/modules/Findexpat.cmake:33 (find_package)
opencolorio>   share/cmake/modules/FindExtPackages.cmake:29 (find_package)
opencolorio>   CMakeLists.txt:239 (include)
opencolorio> -- Configuring incomplete, errors occurred!
opencolorio> See also "/build/source/build/CMakeFiles/CMakeOutput.log".
error: builder for '/nix/store/w57bv43wn3a11v6bphsn2qbm5fian74s-opencolorio-2.0.1.drv' failed with exit code 1;
...
```

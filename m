From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Thu, 20 Jul 2023 15:19:21 +0000
Message-ID: <240543.c1644121912@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1644121912
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @Guekka , I ran into problems when using you package, but I don't know enough of nix to be able to diagnose.
> 
> When I run `vcpkg install glm`, it is not able to compile anything:
> 
> ```
> $ vcpkg install glm
> Computing installation plan...
> The following packages will be built and installed:
>     glm:arm64-osx -> 0.9.9.8#2
> Detecting compiler hash for triplet arm64-osx...
> error: while detecting compiler information:
> The log file content at "/Users/myuser/.vcpkg/root/buildtrees/detect_compiler/stdout-arm64-osx.log" is:
> -- Found external ninja('1.11.1').
> -- Configuring arm64-osx-rel
> CMake Error at /nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/cmake/vcpkg_execute_required_process.cmake:112 (message):
>     Command failed: /nix/store/3f8r736n0vk9zpg4ya5yk1plmf7i0pdq-cmake-3.26.4/bin/cmake /nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/detect_compiler -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/Users/myuser/.vcpkg/root/packages/detect_compiler_arm64-osx -DCMAKE_MAKE_PROGRAM=/nix/store/2mbw6nfbmipcg59afzz71c2c4msrc3k5-ninja-1.11.1/bin/ninja -DCMAKE_SYSTEM_NAME=Darwin -DBUILD_SHARED_LIBS=OFF -DVCPKG_CHAINLOAD_TOOLCHAIN_FILE=/nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/toolchains/osx.cmake -DVCPKG_TARGET_TRIPLET=arm64-osx -DVCPKG_SET_CHARSET_FLAG=ON -DVCPKG_PLATFORM_TOOLSET=external -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_PACKAGE_REGISTRY=ON -DCMAKE_FIND_PACKAGE_NO_SYSTEM_PACKAGE_REGISTRY=ON -DCMAKE_INSTALL_SYSTEM_RUNTIME_LIBS_SKIP=TRUE -DCMAKE_VERBOSE_MAKEFILE=ON -DVCPKG_APPLOCAL_DEPS=OFF -DCMAKE_TOOLCHAIN_FILE=/nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/buildsystems/vcpkg.cmake -DCMAKE_ERROR_ON_ABSOLUTE_INSTALL_DESTINATION=ON -DVCPKG_CXX_FLAGS= -DVCPKG_CXX_FLAGS_RELEASE= -DVCPKG_CXX_FLAGS_DEBUG= -DVCPKG_C_FLAGS= -DVCPKG_C_FLAGS_RELEASE= -DVCPKG_C_FLAGS_DEBUG= -DVCPKG_CRT_LINKAGE=dynamic -DVCPKG_LINKER_FLAGS= -DVCPKG_LINKER_FLAGS_RELEASE= -DVCPKG_LINKER_FLAGS_DEBUG= -DVCPKG_TARGET_ARCHITECTURE=arm64 -DCMAKE_INSTALL_LIBDIR:STRING=lib -DCMAKE_INSTALL_BINDIR:STRING=bin -D_VCPKG_ROOT_DIR=/Users/myuser/.vcpkg/root/ -DZ_VCPKG_ROOT_DIR=/Users/myuser/.vcpkg/root/ -D_VCPKG_INSTALLED_DIR=/Users/myuser/.vcpkg/root/installed -DVCPKG_MANIFEST_INSTALL=OFF -DCMAKE_OSX_ARCHITECTURES=arm64
>     Working Directory: /Users/myuser/.vcpkg/root/buildtrees/detect_compiler/arm64-osx-rel
>     Error code: 1
>     See logs for more information:
>       /Users/myuser/.vcpkg/root/buildtrees/detect_compiler/config-arm64-osx-rel-CMakeCache.txt.log
>       /Users/myuser/.vcpkg/root/buildtrees/detect_compiler/config-arm64-osx-rel-out.log
>       /Users/myuser/.vcpkg/root/buildtrees/detect_compiler/config-arm64-osx-rel-err.log
> 
> Call Stack (most recent call first):
>   /nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/cmake/vcpkg_configure_cmake.cmake:344 (vcpkg_execute_required_process)
>   /nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/detect_compiler/portfile.cmake:18 (vcpkg_configure_cmake)
>   /nix/store/qmsk7gnis54kj209cw3ni6rlxm29xksc-vcpkg-2023.06.20/share/vcpkg/scripts/ports.cmake:147 (include)
> 
> 
> 
> error: vcpkg was unable to detect the active compiler's information. See above for the CMake failure output.
> ```
> 
> This is because it cannot find the current compiler and it chokes when it tries to detect one from the environment. It also fails to use registries with a ssh git repo address since it cannot find ssh.
> 
> I think this is because of `wrapProgram`. If I add `openssh` in the `runtimeDeps` list it can fetch using ssh, but adding the compiler is a bit more complicated since I define a very specific compiler in my `shell.nix` file of my own projects, so vcpkg must use the same.
> 
> If I remove `wrapProgram` it works again. Do you have an idea how to fix it in my case and how to make it work with the compiler I defined for my project's nix shell?

The `wrapProgram` call forces vcpkg to use the PATH we gave it. This means it can only use the `gcc` binary we provided in the Nix file
However, I can see two ways to fix that
1. With an overlay, add your specific compiler to the runtime dependencies
2. Instead of using `wrapProgram --set`, we could use `wrapProgram --suffix`. This means it would first look into the current PATH before the default one. This doesn't feel very reproducible, but might be acceptable

What do you think?

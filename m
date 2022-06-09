From: "nigelgbanks" <nigelgbanks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.vadimcn.vscode-lldb fails to build
Date: Thu, 09 Jun 2022 14:24:25 +0000
Message-ID: <176697.c1151187001@nixpkgs.nixlore.dev>
In-Reply-To: <176697@nixpkgs.nixlore.dev>
References: <176697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176697#issuecomment-1151187001
X-GitHub-Login: nigelgbanks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce the issue locally.

1. Updated my `flake.nix` (_I'm not using channels_) to create an input `test` that pull from the same commit noted in your info dump `github:nixos/nixpkgs/b62ada4`. 
2. Updated my `flake.lock` file `nix flake lock --update-input test`
3. Installed the changes `sudo nixos-rebuild switch --flake .`
4. In a separate folder performed the build `nix build test#vscode-extensions.vadimcn.vscode-lldb`

It built successfully, the following is the build output for me:

```log
unpacking sources
unpacking source archive /nix/store/r76hx9v55jy9qw26fw714k53klinpj43-source
source root is source
patching sources
applying patch /nix/store/lfx8vn5iarkl3d5b0ayf5avi7pk1sfqh-cmake-build-extension-only.patch
patching file CMakeLists.txt
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/doc/CodeLLDB -DCMAKE_INSTALL_INFODIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/include -DCMAKE_INSTALL_SBINDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ranlib -DCMAKE_AR=/nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10 -DVERSION_SUFFIX= 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Version 1.6.10
-- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter) 
-- The C compiler identification is GNU 11.3.0
-- The CXX compiler identification is GNU 11.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Configuring done
-- Generating done
-- Build files have been written to: /build/source/build/debuggee
-- Configuring done
-- Generating done
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_NAME_DIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025
    CMAKE_SKIP_BUILD_RPATH


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
building
build flags: -j2 -l2 SHELL=/nix/store/0d3wgx8x6dxdb2cpnq105z23hah07z7l-bash-5.1-p16/bin/bash vsix_bootstrap
[ 14%] Generating extension.js

> vscode-lldb@1.6.10 webpack
> webpack "--mode=production" "--stats=minimal" "--output-path=/build/source/build" "--output-filename=extension.js" "/build/source/extension/main.ts"

1 asset
39 modules
webpack 5.72.1 compiled successfully in 4934 ms
[ 14%] Built target extension
[ 28%] Copying /build/source/CHANGELOG.md to /build/source/build/CHANGELOG.md
[ 42%] Copying /build/source/syntaxes/disassembly.json to /build/source/build/syntaxes/disassembly.json
[ 57%] Copying /build/source/README.md to /build/source/build/README.md
[ 71%] Copying /build/source/images/lldb.png to /build/source/build/images/lldb.png
[ 85%] Copying /build/source/images/user.svg to /build/source/build/images/user.svg
[100%] Copying /build/source/images/users.svg to /build/source/build/images/users.svg

> vscode-lldb@1.6.10 vsce
> vsce "package" "--baseContentUrl" "https://github.com/vadimcn/vscode-lldb/blob/v1.6.10" "--baseImagesUrl" "https://github.com/vadimcn/vscode-lldb/raw/v1.6.10" "-o" "/build/source/build/codelldb-bootstrap.vsix"

 DONE  Packaged: /build/source/build/codelldb-bootstrap.vsix (10 files, 74.69KB)
[100%] Built target vsix_bootstrap
installing
Archive:  ./codelldb-bootstrap.vsix
  inflating: ./vsix-extracted/extension/CHANGELOG.md  
  inflating: ./vsix-extracted/extension/extension.js  
  inflating: ./vsix-extracted/extension/images/lldb.png  
  inflating: ./vsix-extracted/extension/images/user.svg  
  inflating: ./vsix-extracted/extension/images/users.svg  
  inflating: ./vsix-extracted/extension/package.json  
  inflating: ./vsix-extracted/extension/README.md  
  inflating: ./vsix-extracted/extension/syntaxes/disassembly.json  
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10
shrinking /nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped
shrinking /nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10/share/vscode/extensions/vadimcn.vscode-lldb/adapter/libcodelldb.so
strip is /nix/store/r7r10qvsqlnvbzjkjinvscjlahqbxifl-gcc-wrapper-11.3.0/bin/strip
patching script interpreter paths in /nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10
checking for references to /build/ in /nix/store/cglzja181vxb51a49fgcl8qvh7a4npq5-vscode-extension-vadimcn-vscode-lldb-1.6.10...

```

I'm not sure how to proceed without further information so I can get a reproducible error. It might be some other package override.

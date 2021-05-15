From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 13:08:59 +0000
Message-ID: <123103.rc632947690@nixpkgs.nixlore.dev>
In-Reply-To: <123103.patch.0046076950b0@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev> <123103.patch.0046076950b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#discussion_r632947690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/compiler-rt/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/10/compiler-rt/gnu-install-dirs.patch
> @@ -19,7 +19,7 @@ index 35a48c6af29c..e4300f256091 100644
>     # Install in Clang resource directory.
>     install(FILES ${file_name}
>  -    DESTINATION ${COMPILER_RT_INSTALL_PATH}/share
> -+    DESTINATION ${COMPILER_RT_INSTALL_PATH}/${CMAKE_INSTALL_FULL_INCLUDEDIR}
> ++    DESTINATION ${COMPILER_RT_INSTALL_PATH}/${CMAKE_INSTALL_FULL_DATADIR}

As @primeos [pointed out](https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841653420), `${COMPILER_RT_INSTALL_PATH}` has to be empty, so why not get rid of it completely?
```suggestion
+    DESTINATION ${CMAKE_INSTALL_FULL_DATADIR}
```
Also see https://github.com/jtojnar/cmake-snips#assuming-cmake_install_dir-is-relative-path.

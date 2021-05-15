From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 13:14:21 +0000
Message-ID: <123103.rc632948275@nixpkgs.nixlore.dev>
In-Reply-To: <123103.rc632947690@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev> <123103.rc632947690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#discussion_r632948275
X-GitHub-Login: primeos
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

I'm not sure why that choice was made (could have reasons, e.g. if there's a similar upstream patch but combining those paths without something like ~~`get_filename_component()`~~ (forgot how the `os.path.join()`-like function was named but IIRC there was one for CMake) seems unlikely) but it affects all of `gnu-install-dirs.patch` and that should be done in a separate PR IMO / is out-of-scope here (there are much more pressing concerns atm).

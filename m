From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{7-12}.compiler-rt: install resource files to DATADIR
Date: Sat, 15 May 2021 18:13:04 +0000
Message-ID: <123103.rc632989713@nixpkgs.nixlore.dev>
In-Reply-To: <123103.rc632947690@nixpkgs.nixlore.dev>
References: <123103@nixpkgs.nixlore.dev> <123103.rc632947690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123103#discussion_r632989713
X-GitHub-Login: sternenseemann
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

I'm not quite sure. Doing the right thing would mean touching the `gnu-install-dirs.patch` for every llvm related package we have currently which means 60 patches would need to be touched and reviewed 😐

I personally don't think I'll have the time to do this especially not in time for the next staging-next PR.

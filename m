From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Fri, 06 Sep 2024 13:37:32 +0000
Message-ID: <245379.rc1747143098@nixpkgs.nixlore.dev>
In-Reply-To: <245379.rc1747010442@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev> <245379.rc1747010442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#discussion_r1747143098
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
> @@ -29,6 +35,12 @@ qtModule {
>      })
>    ];
>  
> +  postPatch = ''
> +    # llvm-config --includedir gives libllvm includedir, looks for libclang header there
> +    substituteInPlace src/qdoc/configure.pri \
> +      --replace-fail "\''$\''$CLANG_INCLUDEPATH/clang-c" "${lib.getDev llvmPackages.libclang}/include/clang-c"

Also moved to a patch now.

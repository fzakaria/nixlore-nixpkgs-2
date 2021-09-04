From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 09:31:03 +0000
Message-ID: <136107.rc702261795@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r702261795
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -34,18 +34,41 @@ let
> [...]
> 
> -stdenv.mkDerivation {
> +  libcxxIncDir = "${llvmPackages_10.libcxx.dev}/include/c++/v1";
> +  libcxxLibDir = "${llvmPackages_10.libcxx.out}/lib";
> +  clangCxxFlags = "-nostdinc++ -isystem ${libcxxIncDir}";
> +  clangCxxLdflags = "-nostdlib++ -L ${libcxxIncDir} -Wl,-rpath,${libcxxLibDir} -lc++ -lc++abi";
> +
> +  # Building with libc++ implies that all statically linked c++ deps are also

maybe you want to build pkgs.pkgsStatic.pkgsLLVM.qtbase then?
can you add a comment as to why you are using clang instead of the default compiler in stdenv? Doesn't that force all dependent apps to also compile with clang?

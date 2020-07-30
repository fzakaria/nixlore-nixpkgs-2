From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Thu, 30 Jul 2020 23:08:13 +0000
Message-ID: <93912.rc463319752@nixpkgs.nixlore.dev>
In-Reply-To: <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r463319752
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -9,22 +9,36 @@ stdenv.mkDerivation {
> [...]
> +    INCLUDE_FIX="-I $PWD/projects/clang/include"
> +    INCLUDE_FIX+=" -I $PWD/build/projects/clang/include"
> +
> +    cmakeFlagsArray+=(-DCMAKE_CXX_FLAGS="$INCLUDE_FIX")
>    '';
>  
> -  cmakeFlags = [ "-DLLVM_INCLUDE_TESTS=OFF" ];
> +  buildFlags = [ "clangBasic" "libtapi" ];

do you need clangBasic here? we're already building it elsewhere, so i was hoping we could leave it off

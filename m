From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.grpc: fix build
Date: Thu, 07 Oct 2021 19:59:51 +0000
Message-ID: <140880.rc724491126@nixpkgs.nixlore.dev>
In-Reply-To: <140880.rc724482020@nixpkgs.nixlore.dev>
References: <140880@nixpkgs.nixlore.dev> <140880.rc724482020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140880#discussion_r724491126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -57,7 +57,12 @@ stdenv.mkDerivation rec {
>      "-DgRPC_ABSL_PROVIDER=package"
>      "-DBUILD_SHARED_LIBS=ON"
>      "-DCMAKE_SKIP_BUILD_RPATH=OFF"
> -    "-DCMAKE_CXX_STANDARD=17"
> +    # Needs to be compiled with -std=c++11 for clang < 11. Interestingly this is
> +    # only an issue with the useLLVM stdenv, not the darwin stdenv…
> +    # https://github.com/grpc/grpc/issues/26473#issuecomment-860885484
> +    (if (stdenv.hostPlatform.useLLVM or false) && lib.versionOlder stdenv.cc.cc.version "11.0"

I don't think it makes sense — it's an implementation detail of a very specific bootstrapping mechanism in only the cross `stdenv` and I wouldn't like generating this unconditionally and thus making it part of the “proper” platform API. Without knowing about nixpkgs internals this attribute is very confusing: E. g. on darwin `useLLVM` is missing (false) despite clang being used for all compilation.

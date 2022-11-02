From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 02 Nov 2022 13:43:43 +0000
Message-ID: <198805.rc1011790157@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1011747850@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1011747850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1011790157
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -54,22 +54,26 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> +  cmakeFlags =
> +    let
> +      # Needs to be compiled with -std=c++11 for clang < 11. Interestingly this is
> +      # only an issue with the useLLVM stdenv, not the darwin stdenv…
> +      # https://github.com/grpc/grpc/issues/26473#issuecomment-860885484
> +      useLLVMAndOldCC = (stdenv.hostPlatform.useLLVM or false) && lib.versionOlder stdenv.cc.cc.version "11.0";
> +      cxxStandard = if useLLVMAndOldCC then "11" else "17";

The default if `CMAKE_CXX_STANDARD` is not set is 14 for grpc 1.48.1, which explains why it needs to be set at all.

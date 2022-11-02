From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Wed, 02 Nov 2022 13:41:37 +0000
Message-ID: <198805.rc1011786769@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1011747850@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1011747850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1011786769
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

`grpc` fails to link with undefined reference errors when `CMAKE_CXX_STANDARD` is not set to 17. Since the default is 17 in nixpkgs, and arrow-cpp requires 17, then setting this to 17 seems like the right thing to do except in the case that was originally there setting it to 11.

Are you suggesting we can delete the `useLLVMAndOldCC` as well and just set `CMAKE_CXX_STANDARD` to `17`?

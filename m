From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 23:39:02 +0000
Message-ID: <202015.rc1034160112@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1034120350@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1034120350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034160112
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -49,6 +53,17 @@ in gcc11Stdenv.mkDerivation {
>      "-DENABLE_UNICODE_DATABASE_DOWNLOAD=false"
>    ];
>  
> +  # error: use of undeclared identifier 'aligned_alloc'
> +  NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0") [
> +    "-include mm_malloc.h"
> +    "-Daligned_alloc=_mm_malloc"
> +  ]);

It seemed (perhaps incorrectly) to me that `llvmPackages_14.stdenv` was pulling `darwin.apple_sdk` stuffs. Moved to #203532 as the fix gets complicated when adding aarch64-linux support.

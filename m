From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Mon, 28 Nov 2022 22:36:06 +0000
Message-ID: <202015.rc1034120350@nixpkgs.nixlore.dev>
In-Reply-To: <202015@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1034120350
X-GitHub-Login: SuperSandro2000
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

Why not use the 11 sdk for both darwin platforms?

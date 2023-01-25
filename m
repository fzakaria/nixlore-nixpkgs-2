From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: unstable-2022-09-29 -> unstable-2023-01-17
Date: Wed, 25 Jan 2023 18:36:56 +0000
Message-ID: <211266.rc1087034341@nixpkgs.nixlore.dev>
In-Reply-To: <211266.patch.d7e31cc214af@nixpkgs.nixlore.dev>
References: <211266@nixpkgs.nixlore.dev> <211266.patch.d7e31cc214af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211266#discussion_r1087034341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -47,17 +44,18 @@ stdenv.mkDerivation {
> [...]
>      "-DENABLE_UNICODE_DATABASE_DOWNLOAD=false"
>    ];
>  
> -  # error: use of undeclared identifier 'aligned_alloc'
> -  NIX_CFLAGS_COMPILE = toString (lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0") [
> +  NIX_CFLAGS_COMPILE = [
> +    "-Wno-error"
> +  ] ++ lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.targetPlatform.darwinSdkVersion "11.0") [

Why not use the new darwin sdk all the time?

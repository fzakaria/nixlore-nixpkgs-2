From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 00:57:42 +0000
Message-ID: <184395.rc937258386@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240871@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937258386
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -251,13 +265,19 @@ let
>  
>      inherit meta;
>    };
> +  platformTag =
> +    if stdenv.targetPlatform.isLinux then
> +      "manylinux2010_${stdenv.targetPlatform.linuxArch}"
> +    else if stdenv.targetPlatform.isDarwin then
> +      "macosx_10_9_${stdenv.targetPlatform.linuxArch}"

That comes from https://github.com/google/jax/blob/jaxlib-v0.3.0/build/build_wheel.py#L261-L262, looks like `macosx_11_0` is only used for arm on `0.3.0`.

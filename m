From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 00:09:44 +0000
Message-ID: <184395.rc937240871@nixpkgs.nixlore.dev>
In-Reply-To: <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.patch.633d5cb10fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937240871
X-GitHub-Login: samuela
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

Why `macosx_10_9`? It looks like the pypi wheels are using the `macosx_11_0` tag already: https://pypi.org/project/jaxlib/#files.

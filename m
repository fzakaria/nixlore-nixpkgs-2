From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: fix darwin build
Date: Thu, 04 Aug 2022 01:00:34 +0000
Message-ID: <184395.rc937259304@nixpkgs.nixlore.dev>
In-Reply-To: <184395.rc937240871@nixpkgs.nixlore.dev>
References: <184395@nixpkgs.nixlore.dev> <184395.rc937240871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184395#discussion_r937259304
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

ah I see... very good catch. And I guess for the time being we will only support x86_64-darwin anyhow?

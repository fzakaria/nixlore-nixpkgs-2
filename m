From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-fonts: add font selection parameter
Date: Wed, 08 Feb 2023 11:35:26 +0000
Message-ID: <201556.rc1100010544@nixpkgs.nixlore.dev>
In-Reply-To: <201556.rc1100007956@nixpkgs.nixlore.dev>
References: <201556@nixpkgs.nixlore.dev> <201556.rc1100007956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201556#discussion_r1100010544
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/google-fonts/default.nix b/pkgs/data/fonts/google-fonts/default.nix
> @@ -31,13 +39,26 @@ stdenvNoCC.mkDerivation {
> [...]
>    dontBuild = true;
>  
> +  # The font files are in the fonts directory and use two naming schemes:
> +  # FamilyName-StyleName.ttf and FamilyName[param1,param2,...].ttf
> +  # This installs all fonts if fonts is empty and otherwise only
> +  # the specified fonts by FamilyName. To do this, it invokes
> +  # `find` 2 times for every font, anyone is free to do this
> +  # in a more efficient way.

but more generally:

google-fonts is a huge package (1.5 GB uncompressed)
and i would prefer one package per font family

let me have a look ...

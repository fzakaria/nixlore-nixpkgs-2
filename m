From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Fri, 03 Jul 2020 10:42:08 +0000
Message-ID: <92152.rc449515623@nixpkgs.nixlore.dev>
In-Reply-To: <92152.patch.ae9f5534bccd@nixpkgs.nixlore.dev>
References: <92152@nixpkgs.nixlore.dev> <92152.patch.ae9f5534bccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92152#discussion_r449515623
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -39,8 +39,8 @@ stdenv.mkDerivation rec {
>      ];
>    };
>  
> -  # TODO: needs to tweak Makefile-fonts to avoid download fonts
> -  doCheck = false; /*stdenv.targetPlatform == stdenv.hostPlatform
> +  /*
> +  stdenv.targetPlatform == stdenv.hostPlatform

This change is surprising. The comment was a previous value of the `doCheck` attribute. Now it becomes very mysterious.

If you want to enable the check, you should state `doCheck = true;` and maybe fix the `checkTarget` value (and add `poppler` to the `checkInputs`).

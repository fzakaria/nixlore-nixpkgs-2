From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] image_optim: add oxipng, fix optional workers
Date: Mon, 23 Jan 2023 22:13:57 +0000
Message-ID: <178368.rc1084626083@nixpkgs.nixlore.dev>
In-Reply-To: <178368.patch.96c41775f044@nixpkgs.nixlore.dev>
References: <178368@nixpkgs.nixlore.dev> <178368.patch.96c41775f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178368#discussion_r1084626083
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/image_optim/default.nix b/pkgs/applications/graphics/image_optim/default.nix
> @@ -15,18 +16,31 @@
>  with lib;
>  
>  let
> -  optionalDepsPath = []
> -    ++ optional withPngcrush pngcrush
> +  optionalDepsPath = optional withPngcrush pngcrush
>      ++ optional withPngout pngout

Maybe we should set this off by default to beable to build the package on ofborg.

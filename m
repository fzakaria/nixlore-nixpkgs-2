From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape-extensions.applytransforms: 0.0.0+unstable=2021-05-11
Date: Fri, 25 Jun 2021 09:48:01 +0000
Message-ID: <128037.rc658639276@nixpkgs.nixlore.dev>
In-Reply-To: <128037.patch.5efd65b2d94b@nixpkgs.nixlore.dev>
References: <128037@nixpkgs.nixlore.dev> <128037.patch.5efd65b2d94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128037#discussion_r658639276
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/with-extensions.nix b/pkgs/applications/graphics/inkscape/with-extensions.nix
> @@ -2,13 +2,19 @@
> [...]
> -, inkscapeExtensions ? []
> +, inkscapeExtensions ? [ ]
> +, inkscape-extensions
>  }:
>  
> +let
> +  allExtensions = lib.filter (pkg: lib.isDerivation pkg && !pkg.meta.broken or false) (lib.attrValues inkscape-extensions);
> +  selectedExtensions = if inkscapeExtensions == null then allExtensions else inkscapeExtensions;

all-the-things!

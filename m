From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildLuaPackage: enable __structuredAttrs rocks
Date: Mon, 24 Apr 2023 15:32:06 +0000
Message-ID: <224553.rc1175463770@nixpkgs.nixlore.dev>
In-Reply-To: <224553.patch.30a70671f49d@nixpkgs.nixlore.dev>
References: <224553@nixpkgs.nixlore.dev> <224553.patch.30a70671f49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224553#discussion_r1175463770
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -205,16 +201,14 @@ let
> [...]
>    meta = {
>      platforms = lua.meta.platforms;
>      # add extra maintainer(s) to every package
> -    maintainers = (meta.maintainers or []) ++ [ ];
> +    maintainers = (attrs.meta.maintainers or []) ++ [ ];
>      broken = disabled;
> -  } // meta;
> +  } // attrs.meta;

`attrs.meta or {}`

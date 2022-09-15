From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Thu, 15 Sep 2022 12:20:35 +0000
Message-ID: <191171.rc971915058@nixpkgs.nixlore.dev>
In-Reply-To: <191171.rc971870349@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev> <191171.rc971870349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#discussion_r971915058
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -250,58 +251,191 @@ let
> [...]
> +      type = platforms.type;
> +      default = [];
> +    };
>    };
>  
> -  checkMetaAttr = k: v:
> -    if metaTypes?${k} then
> -      if metaTypes.${k}.check v then null else "key '${k}' has a value ${toString v} of an invalid type ${builtins.typeOf v}; expected ${metaTypes.${k}.description}"

Only its name, `check`, is wrong. We need a function that evaluates as little as possible (WHNF) when checking definitions in the module system.

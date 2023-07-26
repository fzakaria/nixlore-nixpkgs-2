From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Wed, 26 Jul 2023 14:04:49 +0000
Message-ID: <245322.rc1275010220@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273286819@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273286819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1275010220
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -453,4 +507,16 @@ let
> [...]
>    };
>  
> +  # Given a list of values which do not contain functions, return
> +  # another list with duplicates removed, in undefined but
> +  # deterministic order.
> +  #
> +  # TODO: possibly move into /lib/
> +  internStringifiable = list:

@piegamesde `<` is not defined on null or sets, is always `false` for functions, and is not defined across types either. it being defined for lists is a relatively recent addition even. it *can* however be implemented for all nix types (except functions, realistically) as a user function, which is why we wanted a generic allUnique in that PR

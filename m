From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Bracket the nested type descriptions for easier reading
Date: Thu, 15 Sep 2022 12:09:04 +0000
Message-ID: <180007.rc971903809@nixpkgs.nixlore.dev>
In-Reply-To: <180007.rc912526701@nixpkgs.nixlore.dev>
References: <180007@nixpkgs.nixlore.dev> <180007.rc912526701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180007#discussion_r971903809
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -397,7 +397,7 @@ rec {
>  
>      listOf = elemType: mkOptionType rec {
>        name = "listOf";
> -      description = "list of ${elemType.description}";
> +      description = "list of (${elemType.description})";

One could do `"(list of ${elemType.description})"` and similarly for all container types. This would easily give use the correct behavior on primitive types, at the cost of having unnecessary parentheses at the top level (which could probably be stripped).

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Thu, 17 Feb 2022 19:48:18 +0000
Message-ID: <149689.rc809414073@nixpkgs.nixlore.dev>
In-Reply-To: <149689.rc767169154@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.rc767169154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r809414073
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -493,6 +497,31 @@ rec {
>        modules = toList modules;
>      };
>  
> +    # The type of a type!
> +    type = mkOptionType {
> +      name = "type";
> +      description = "type";
> +      check = isAttrs;

Also in the module system there's other "types" than just option types, see the other values that `_type` can have. So I think naming this `types.optionType` is very fitting.

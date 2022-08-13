From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 13 Aug 2022 08:55:46 +0000
Message-ID: <167388.rc945115415@nixpkgs.nixlore.dev>
In-Reply-To: <167388@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r945115415
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,130 @@ rec {
> [...]
> +    v:
> +    let
> +      isFloat = builtins.isFloat or (x: false);
> +      isHexString = str: builtins.match "^[+-]?0x[0-9a-fA-F]+$" str != null;
> +      isOctalString = str: builtins.match "^[+-]?0[1-7][0-7]*$" str != null;
> +      isLongString = str: builtins.match "^[+-]?[0-9]+L$" str != null;
> +      isNumber = x: (isHexString x) || (isOctalString x) || (isLongString x);
> +      isScalar = builtins.isString or isNumber or builtins.isFloat or builtins.isBool;

oops, this line isn't used

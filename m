From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: add settings option
Date: Sun, 15 Jan 2023 12:19:31 +0000
Message-ID: <210701.rc1070578451@nixpkgs.nixlore.dev>
In-Reply-To: <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
References: <210701@nixpkgs.nixlore.dev> <210701.patch.c51dd423118c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210701#discussion_r1070578451
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -38,29 +38,57 @@ let
> [...]
> +    else if isInt v then toString v
> +    else if isBool v then toString (if v then 1 else 0)
> +    else abort "The Wordpress config value ${lib.generators.toPretty {} v} can not be encoded."
> +  ;
> +
> +  mkPhpAttrVals = v: flatten (mapAttrsToList mkPhpKeyVal v);
> +  mkPhpKeyVal = k: v: let
> +    values = if (isAttrs v) || !isAttrs v then

What is the goal behind this condition? As far as I can tell, this will always evaluate to true?

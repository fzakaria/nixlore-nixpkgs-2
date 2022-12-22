From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/slurm: rewrite module to RFC 0042 style settings
Date: Thu, 22 Dec 2022 17:06:53 +0000
Message-ID: <161815.rc1055670432@nixpkgs.nixlore.dev>
In-Reply-To: <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
References: <161815@nixpkgs.nixlore.dev> <161815.patch.769a76d6ba51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161815#discussion_r1055670432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -3,57 +3,62 @@
> [...]
> +        else if isBool val then (if val then "YES" else "NO")
> +        else if isAttrs val then concatStringsSep " " (mapAttrsToList (k: v: "${k}=${valueToString v}") val)
> +        else toString val;
> +
> +    in {
> +      type = with types; let
> +        valueType = oneOf ([
> +          (listOf valueType)

Is the slurm config format actually fully recursive? Can you have arbitrarily deeply nested attributes? From a quick glance I think it's not, in which case the type should be adjusted to match

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 12:15:29 +0000
Message-ID: <234615.rc1228030347@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227359058@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227359058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1228030347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> [...]
> +
> +  mkValue = v:
> +    if builtins.isBool v then
> +      mkBoolean v
> +    else if builtins.isInt v then
> +      mkInt32 v
> +    else if builtins.isFloat v then
> +      mkDouble v

In the future, GSettings module could use the dconf module to set settings and validate them against GSettings schemas. That way we would not need to care about which integer type is expected, we could just find out from the schema.

But that is orthogonal and the removal makes sense even if `dconf` becomes only a low-level module.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:13:26 +0000
Message-ID: <234615.rc1227359429@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227359429
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> [...]
> +      mkInt32 v
> +    else if builtins.isFloat v then
> +      mkDouble v
> +    else if builtins.isString v then
> +      mkString v
> +    else if builtins.isList v then
> +      if v == [ ] then mkArray type.string [ ] else mkArray (elemTypeOf v) v
> +    else if builtins.isAttrs v && (v._type or "") == "gvariant" then

This can use `isGVariant` function.

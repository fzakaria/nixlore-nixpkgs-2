From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:12:26 +0000
Message-ID: <234615.rc1227359058@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227359058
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

I am still not sure it is a good idea to implicitly consider nix numbers `int32`. Accidentally using Nix number instead `mkUint32` is one of the most common sources of broken configurations.

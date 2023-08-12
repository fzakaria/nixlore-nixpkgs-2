From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 13:59:41 +0000
Message-ID: <246939.rc1292317495@nixpkgs.nixlore.dev>
In-Reply-To: <246939.patch.ae5d48dbb101@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev> <246939.patch.ae5d48dbb101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#discussion_r1292317495
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -818,34 +826,64 @@ rec {
>  
>      # A value from a set of allowed ones.
>      enum = values:
> +      #assert lib.assertMsg (isList values)
> +      #  "enum: `values` must be a list: ${toPretty {} values}";
> +      enumWith (map (v: nameValuePair v v) (lib.unique values));

Changing the existing `types.enum` will slow it down, which may be sufficiently significant that we may prefer to keep the old definition.
The slowdown will be caused by the extra intermediate values and closures. Unfortunately Nix is not a compiled language with an optimizer.

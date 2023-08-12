From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: Add `enumAttrs` and `enumWith`
Date: Sat, 12 Aug 2023 14:55:28 +0000
Message-ID: <246939.rc1292337098@nixpkgs.nixlore.dev>
In-Reply-To: <246939.rc1292317495@nixpkgs.nixlore.dev>
References: <246939@nixpkgs.nixlore.dev> <246939.rc1292317495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246939#discussion_r1292337098
X-GitHub-Login: one-d-wide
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

I see, `lib.unique` is probably particularly slow. I added it not to accidentaly trigger an uniqueness assertion  in `enumWith` (it is rather arbitrary, so I will remove it anyway), which is off now because of some laziness tricks.

I think explicit interface assertion is much more usefull for debugging than a random exception in the implementation, so is there a way to keep it?

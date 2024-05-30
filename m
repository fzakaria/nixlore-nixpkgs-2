From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Thu, 30 May 2024 17:13:30 +0000
Message-ID: <257511.rc1621131872@nixpkgs.nixlore.dev>
In-Reply-To: <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev> <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#discussion_r1621131872
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,86 @@
> [...]
> +                      wildcard.type
> +                      fieldDefs
> +                    ).mergedValue
> +                  )
> +                )
> +                extraData;
> +      nestedTypes = fields // {
> +        # potential collision with `_wildcard` field

Unimportant, but I guess we could rename the original fields of that satisfy regex `_*wildcard` to get an extra underscore. (The word wildcard looks weird in a regex, but it's just the literal word)

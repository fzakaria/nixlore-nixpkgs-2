From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Wed, 14 Aug 2024 15:24:52 +0000
Message-ID: <257511.rc1717138806@nixpkgs.nixlore.dev>
In-Reply-To: <257511.rc1621131872@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev> <257511.rc1621131872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#discussion_r1717138806
X-GitHub-Login: MattSturgeon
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

Should it be an error for nested types to have a wildcard option?

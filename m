From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Wed, 14 Aug 2024 14:35:32 +0000
Message-ID: <257511.rc1717054455@nixpkgs.nixlore.dev>
In-Reply-To: <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev> <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#discussion_r1717054455
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/record.nix b/lib/types/record.nix
> @@ -0,0 +1,86 @@
> [...]
> +          else
> +            requiredFieldValues //
> +              mapAttrs
> +                (fieldName: fieldDefs:
> +                  builtins.addErrorContext ("while evaluating the wildcard field `${fieldName}' of option `${showOption loc}'") (
> +                    (mergeDefinitions
> +                      (loc ++ [fieldName])
> +                      wildcard.type

```suggestion
                      optionalFields.${fieldName} or wildcard.type
```

+ move all of this outside the `wildcard == null` conditional above.

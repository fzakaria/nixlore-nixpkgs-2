From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskell-modules: Fixes build for beam-* and postgresql-simple-migration
Date: Sun, 04 Apr 2021 11:46:56 +0000
Message-ID: <118434.rc606790086@nixpkgs.nixlore.dev>
In-Reply-To: <118434@nixpkgs.nixlore.dev>
References: <118434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118434#discussion_r606790086
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1027,10 +1027,18 @@ self: super: {
> [...]
> +
> +  # dontcheck: Even though pg_ctl command is provided during tests it doesn't work.
>    beam-postgres = overrideCabal super.beam-postgres (drv: {
> +    jailbreak = true;
> +    doCheck = false;
>      testToolDepends = (drv.testToolDepends or []) ++ [pkgs.postgresql];
> -    });
> +    })));

These parens are now too much, I forgot to include that line in my suggestion.

```suggestion
    });
```

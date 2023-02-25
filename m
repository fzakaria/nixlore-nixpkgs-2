From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 22:01:29 +0000
Message-ID: <161084.rc1117985084@nixpkgs.nixlore.dev>
In-Reply-To: <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117985084
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -129,27 +141,51 @@ rec {
> [...]
>      pkgs:
>        # Name for the package, shown in option description
>        name:
> -      { default ? [ name ], example ? null }:
> -      let default' = if !isList default then [ default ] else default;
> +      {
> +        # The attribute path where the default package is located
> +        default ? if isList name then name else [ name ],

this could be simpler with how `default'` is built, right?
```suggestion
        default ? name,
```
otherwise looks good.

From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 22:52:37 +0000
Message-ID: <161084.rc1117990204@nixpkgs.nixlore.dev>
In-Reply-To: <161084.rc1117985084@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.rc1117985084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117990204
X-GitHub-Login: schuelermine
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

Done

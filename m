From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 12:24:35 +0000
Message-ID: <155669.rc788712866@nixpkgs.nixlore.dev>
In-Reply-To: <155669.rc788702766@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.rc788702766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r788712866
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -99,6 +103,33 @@ rec {
> [...]
> +  */
> +  mkPackageOption =
> +    { name ? last default, pkgs, default ? [ name ], example ? null }:
> +    let
> +      default' = if !isList default then
> +        [ default ]
> +      else if head default == "pkgs" then
> +        tail default

I wanted to make it easier to use so it works if you forget the `pkgs`. I see your point.

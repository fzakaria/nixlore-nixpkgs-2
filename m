From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Fri, 13 Jan 2023 19:21:58 +0000
Message-ID: <209375.rc1069919560@nixpkgs.nixlore.dev>
In-Reply-To: <209375.rc1069221035@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.rc1069221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1069919560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +106,82 @@ let
> [...]
> +
> +
> +
>  in /* No rec! Add dependencies on this file at the top. */ {
>  
> +  difference = paths:
> +    let
> +      # Deconstruct every path into its root + subpath

Using `+` for sum types is a bit of a stretch, but it's a thing nonetheless. (And this is not a sum type, but a product type)

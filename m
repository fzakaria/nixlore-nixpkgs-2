From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Thu, 20 Jan 2022 12:10:26 +0000
Message-ID: <155669.rc788702400@nixpkgs.nixlore.dev>
In-Reply-To: <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.patch.c008b3d100a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r788702400
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -99,6 +103,33 @@ rec {
> [...]
>  
> +  /* Creaties an Option attribute set for an option that specifies the
> +     package a module should use.
> +
> +     The argument default is an attribute set path in pkgs.
> +  */
> +  mkPackageOption =
> +    { name ? last default, pkgs, default ? [ name ], example ? null }:

one of `name` or `default` should lose their default, otherwise forgetting about both will give you infinite recursion. `name` seems to be a good candidate since many packages referred to by these options have length-1 attrpaths.

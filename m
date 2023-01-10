From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Tue, 10 Jan 2023 16:56:06 +0000
Message-ID: <204023.rc1066035042@nixpkgs.nixlore.dev>
In-Reply-To: <204023.rc1066009410@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev> <204023.rc1066009410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#discussion_r1066035042
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -1,8 +1,19 @@
> [...]
>  
>  let
> +  pkgs = import ../../../.. {
> +    inherit system;
> +    # Allow python27 with known security issues only for resholve,
> +    # see issue #201859 for the reasoning
> +    # In resholve case this should not be a security issue,
> +    # since it will only be used during build, not runtime

I am going to work in something later. Probably going to throw in `resholve` and expose only `resholve-utils`.

This way is pretty much impossible for someone to use resholve at runtime.

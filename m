From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Tue, 10 Jan 2023 16:37:17 +0000
Message-ID: <204023.rc1066009410@nixpkgs.nixlore.dev>
In-Reply-To: <204023.patch.02b796780607@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev> <204023.patch.02b796780607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#discussion_r1066009410
X-GitHub-Login: dotlambda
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

Again, this claim is simply false as is! Either revert this change or add a resholve derivation that makes it 100% clear it is only supposed to be used at build time.

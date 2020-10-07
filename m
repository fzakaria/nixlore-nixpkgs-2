From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Wed, 07 Oct 2020 09:04:08 +0000
Message-ID: <99198.rc500853512@nixpkgs.nixlore.dev>
In-Reply-To: <99198.rc500444255@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev> <99198.rc500444255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#discussion_r500853512
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -2,11 +2,16 @@
> [...]
>  let
> -  list = import ./data.nix;
> +  list = lib.importJSON ./providers.json;
>  
> -  toDrv = data:
> +  toDrv = name: data:
> +    let
> +      fallbackProviderSourceAddress = "nixpkgs/${data.owner}/${name}";

Good investigation!

This seems to shift the implementation to the `withPlugins` function. Each plugin has to expose their attributes, and then `withPlugins` generates a trampoline script in the right location for each of the included providers.

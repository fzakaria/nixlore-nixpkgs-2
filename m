From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/i2pd: refactor with freeformed submodule (RFC42)
Date: Thu, 23 Jul 2026 18:33:14 +0000
Message-ID: <225601.rc3640479462@nixpkgs.nixlore.dev>
In-Reply-To: <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
References: <225601@nixpkgs.nixlore.dev> <225601.patch.42ddd277fbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225601#discussion_r3640479462
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
> @@ -6,784 +6,550 @@
> [...]
> -  };
> +  inherit (lib) types;
>  
> -  mkKeyedEndpointOpt =
> -    name: addr: port: keyloc:
> -    (mkEndpointOpt name addr port)
> +  # Similar to types.enum of `attrNames attrset`, but maps merged result to `attrset.${value}`
> +  attrEnum =

Instead of rolling your own logic here, maybe it would be easier for other devs to read and reason about using `with lib.types; coercedTo (enum (lib.attrNames attrset)) (x: attrset.${x}) (<final-type>)`?

Most usage of this seems to be coercion of simple types as far as I can see.

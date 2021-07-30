From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Fri, 30 Jul 2021 13:32:49 +0000
Message-ID: <132074.rc679928268@nixpkgs.nixlore.dev>
In-Reply-To: <132074.rc679924059@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev> <132074.rc679924059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#discussion_r679928268
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -4,7 +4,11 @@ with lib;
>  
>  let
>  
> -  pkg = pkgs.sane-backends;
> +  pkg = pkgs.sane-backends.override
> +    (lib.optionalAttrs config.hardware.sane.drivers.scanSnap.enable {
> +      scanSnapDriversUnfree = true;

Oh, I missed those. I guess you could also leave it as is.

Not sure if we can have a tiny performance gain by only overriding if unfree, but it's the module system, so I'd say nicer code is more important.

From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Mon, 03 Jan 2022 21:21:43 +0000
Message-ID: <151795.rc777710149@nixpkgs.nixlore.dev>
In-Reply-To: <151795.rc777709690@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev> <151795.rc777709690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#discussion_r777710149
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -183,6 +183,15 @@ in
> [...]
>  
> +    assertions = [ {
> +      # dhcpcd doesn't start properly with malloc ∉ [ libc scudo ]
> +      # see https://github.com/NixOS/nixpkgs/issues/151696
> +      assertion =
> +        dhcpcd.enablePrivSep
> +          -> elem config.environment.memoryAllocator.provider [ "libc" "scudo" ];
> +      message = "dhcpcd with privilege separation is incompatible with chosen system malloc";

perhaps:

> services.dhcpcd.enablePrivSep can only be true if environment.memoryAlloctaor.provider is either libc or scudo. thisotherone is not compatible.

From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd: fix !enablePrivSep build, nixos/dhcpcd: assert if dhcpcd would crash
Date: Mon, 03 Jan 2022 21:27:09 +0000
Message-ID: <151795.rc777712400@nixpkgs.nixlore.dev>
In-Reply-To: <151795.rc777709690@nixpkgs.nixlore.dev>
References: <151795@nixpkgs.nixlore.dev> <151795.rc777709690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151795#discussion_r777712400
X-GitHub-Login: pennae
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

unfortunately `enablePrivSep` is a package setting rather than a nixos option, so not sure how to reference it in a help text. maybe something extra along the lines of "you can override dhcpcd with enablePrivSep=false to use other allocators"?

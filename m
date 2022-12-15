From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Thu, 15 Dec 2022 13:04:08 +0000
Message-ID: <203011.rc1049616455@nixpkgs.nixlore.dev>
In-Reply-To: <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev> <203011.patch.a43c7b2a70da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#discussion_r1049616455
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -257,282 +15,254 @@ let
> [...]
>  
>        checkReversePath = mkOption {
> -        type = types.either types.bool (types.enum ["strict" "loose"]);
> -        default = kernelHasRPFilter;
> -        defaultText = literalMD "`true` if supported by the chosen kernel";
> +        type = types.either types.bool (types.enum [ "strict" "loose" ]);
> +        default = true;
> +        defaultText = literalMD "`true` except the iptables based firewall is in use and the kernel lacks rpfilter support";

```suggestion
        defaultText = literalMD "`true` except if the iptables based firewall is in use and the kernel lacks rpfilter support";
```

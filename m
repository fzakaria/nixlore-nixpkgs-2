From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: v2rayA should start after nftables
Date: Thu, 02 Feb 2023 05:03:42 +0000
Message-ID: <205784.rc1094026017@nixpkgs.nixlore.dev>
In-Reply-To: <205784.patch.e78f2115bf0c@nixpkgs.nixlore.dev>
References: <205784@nixpkgs.nixlore.dev> <205784.patch.e78f2115bf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205784#discussion_r1094026017
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -12,27 +12,38 @@ with lib;
> [...]
> +          Type = "simple";
> +        };
>  
> -      wantedBy = [ "multi-user.target" ];
> -      path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality
> -    };
> +        wantedBy = [ "multi-user.target" ];
> +        path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality

Does TProxy only work with iptables? Can it work with nftables? If a user choose nftables and he open tproxy, can tproxy work as expect?

From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2raya: v2rayA should start after nftables
Date: Fri, 03 Feb 2023 01:28:10 +0000
Message-ID: <205784.rc1095255611@nixpkgs.nixlore.dev>
In-Reply-To: <205784.rc1094026017@nixpkgs.nixlore.dev>
References: <205784@nixpkgs.nixlore.dev> <205784.rc1094026017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205784#discussion_r1095255611
X-GitHub-Login: Eliot00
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

It seems that nftables is not currently supported https://github.com/v2rayA/v2rayA/issues/293

From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: 1.30.4 -> 1.32.4
Date: Wed, 21 Jul 2021 17:52:19 +0000
Message-ID: <127461.rc674206266@nixpkgs.nixlore.dev>
In-Reply-To: <127461.rc674197258@nixpkgs.nixlore.dev>
References: <127461@nixpkgs.nixlore.dev> <127461.rc674197258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127461#discussion_r674206266
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -244,6 +245,15 @@ in {
>          '';
>        };
>  
> +      firewallBackend = mkOption {
> +        type = types.enum [ "iptables" "nftables" "none" ];
> +        default = "iptables";

If I understand `lib/modules.nix` correctly, `mkOptionDefault` is `1500` and `mkDefault` is `1000`, and the comments indicate that their current use is as intended. So I think that part is sorted now.

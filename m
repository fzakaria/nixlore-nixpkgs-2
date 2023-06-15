From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Thu, 15 Jun 2023 10:28:26 +0000
Message-ID: <209068.rc1230796102@nixpkgs.nixlore.dev>
In-Reply-To: <209068.rc1064743475@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev> <209068.rc1064743475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#discussion_r1230796102
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -41,6 +41,20 @@ in
>        '';
>      };
>  
> +    allowDHCP = mkOption {
> +      default = attrByPath [ "settings" "dhcp" "enabled" ] false cfg;

That appears to be working fine, tests remain passing with this change. I've updated `defaultText` accordingly.
